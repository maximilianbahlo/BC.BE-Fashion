namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
codeunit 5594424 "Create Item Variant"
{
    Access = Internal;
    Permissions = tabledata "Item Variant" = RIMD,
                  tabledata Item = RIMD;

    var
        ItemVariantGlobal: Record "Item Variant";
        ItemGlobal: Record Item;
        SizeRunModule: Codeunit "Create Size Run";
        SizeModule: Codeunit "Create Size";
        ColourModule: Codeunit "Create Colour";
        ItemModule: Codeunit "Create Fashion Item";
        VariantCodeModule: Codeunit "Inventory Label Variant Codes";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateItemPantsSlimRiftVariant1();
        CreateItemPantsSlimRiftVariant10();
        CreateItemPantsSlimRiftVariant11();
        CreateItemPantsSlimRiftVariant112();
        CreateItemPantsSlimRiftVariant12();
        CreateItemPantsSlimRiftVariant13();
        CreateItemPantsSlimRiftVariant14();
        CreateItemPantsSlimRiftVariant15();
        CreateItemPantsSlimRiftVariant16();
        CreateItemPantsSlimRiftVariant17();
        CreateItemPantsSlimRiftVariant18();
        CreateItemPantsSlimRiftVariant19();
        CreateItemPantsSlimRiftVariant2();
        CreateItemPantsSlimRiftVariant20();
        CreateItemPantsSlimRiftVariant21();
        CreateItemPantsSlimRiftVariant22();
        CreateItemPantsSlimRiftVariant23();
        CreateItemPantsSlimRiftVariant24();
        CreateItemPantsSlimRiftVariant25();
        CreateItemPantsSlimRiftVariant26();
        CreateItemPantsSlimRiftVariant27();
        CreateItemPantsSlimRiftVariant28();
        CreateItemPantsSlimRiftVariant29();
        CreateItemPantsSlimRiftVariant3();
        CreateItemPantsSlimRiftVariant4();
        CreateItemPantsSlimRiftVariant5();
        CreateItemPantsSlimRiftVariant6();
        CreateItemPantsSlimRiftVariant7();
        CreateItemPantsSlimRiftVariant8();
        CreateItemPantsSlimRiftVariant9();
        CreateItemPantPerfectSlimQuasarVariant1();
        CreateItemPantPerfectSlimQuasarVariant10();
        CreateItemPantPerfectSlimQuasarVariant11();
        CreateItemPantPerfectSlimQuasarVariant12();
        CreateItemPantPerfectSlimQuasarVariant13();
        CreateItemPantPerfectSlimQuasarVariant14();
        CreateItemPantPerfectSlimQuasarVariant15();
        CreateItemPantPerfectSlimQuasarVariant16();
        CreateItemPantPerfectSlimQuasarVariant17();
        CreateItemPantPerfectSlimQuasarVariant18();
        CreateItemPantPerfectSlimQuasarVariant19();
        CreateItemPantPerfectSlimQuasarVariant2();
        CreateItemPantPerfectSlimQuasarVariant20();
        CreateItemPantPerfectSlimQuasarVariant21();
        CreateItemPantPerfectSlimQuasarVariant22();
        CreateItemPantPerfectSlimQuasarVariant3();
        CreateItemPantPerfectSlimQuasarVariant4();
        CreateItemPantPerfectSlimQuasarVariant5();
        CreateItemPantPerfectSlimQuasarVariant6();
        CreateItemPantPerfectSlimQuasarVariant7();
        CreateItemPantPerfectSlimQuasarVariant8();
        CreateItemJeggingsSlimFitEnigmaVariant1();
        CreateItemJeggingsSlimFitEnigmaVariant10();
        CreateItemJeggingsSlimFitEnigmaVariant11();
        CreateItemJeggingsSlimFitEnigmaVariant12();
        CreateItemJeggingsSlimFitEnigmaVariant13();
        CreateItemJeggingsSlimFitEnigmaVariant14();
        CreateItemJeggingsSlimFitEnigmaVariant15();
        CreateItemJeggingsSlimFitEnigmaVariant16();
        CreateItemJeggingsSlimFitEnigmaVariant17();
        CreateItemJeggingsSlimFitEnigmaVariant18();
        CreateItemJeggingsSlimFitEnigmaVariant19();
        CreateItemJeggingsSlimFitEnigmaVariant2();
        CreateItemJeggingsSlimFitEnigmaVariant20();
        CreateItemJeggingsSlimFitEnigmaVariant21();
        CreateItemJeggingsSlimFitEnigmaVariant3();
        CreateItemJeggingsSlimFitEnigmaVariant4();
        CreateItemJeggingsSlimFitEnigmaVariant5();
        CreateItemJeggingsSlimFitEnigmaVariant6();
        CreateItemJeggingsSlimFitEnigmaVariant7();
        CreateItemJeggingsSlimFitEnigmaVariant8();
        CreateItemJeggingsSlimFitEnigmaVariant9();
        CreateItemSkirtSapporoCrestVariant1();
        CreateItemSkirtSapporoCrestVariant10();
        CreateItemSkirtSapporoCrestVariant11();
        CreateItemSkirtSapporoCrestVariant12();
        CreateItemSkirtSapporoCrestVariant13();
        CreateItemSkirtSapporoCrestVariant14();
        CreateItemSkirtSapporoCrestVariant15();
        CreateItemSkirtSapporoCrestVariant16();
        CreateItemSkirtSapporoCrestVariant17();
        CreateItemSkirtSapporoCrestVariant18();
        CreateItemSkirtSapporoCrestVariant19();
        CreateItemSkirtSapporoCrestVariant2();
        CreateItemSkirtSapporoCrestVariant20();
        CreateItemSkirtSapporoCrestVariant21();
        CreateItemSkirtSapporoCrestVariant22();
        CreateItemSkirtSapporoCrestVariant24();
        CreateItemSkirtSapporoCrestVariant25();
        CreateItemSkirtSapporoCrestVariant28();
        CreateItemSkirtSapporoCrestVariant29();
        CreateItemSkirtSapporoCrestVariant3();
        CreateItemSkirtSapporoCrestVariant4();
        CreateItemSkirtSapporoCrestVariant5();
        CreateItemSkirtSapporoCrestVariant6();
        CreateItemSkirtSapporoCrestVariant7();
        CreateItemSkirtSapporoCrestVariant8();
        CreateItemSkirtSapporoCrestVariant9();
        CreateItemSkirtAlinaMirageVariant1();
        CreateItemSkirtAlinaMirageVariant10();
        CreateItemSkirtAlinaMirageVariant11();
        CreateItemSkirtAlinaMirageVariant12();
        CreateItemSkirtAlinaMirageVariant13();
        CreateItemSkirtAlinaMirageVariant14();
        CreateItemSkirtAlinaMirageVariant15();
        CreateItemSkirtAlinaMirageVariant16();
        CreateItemSkirtAlinaMirageVariant17();
        CreateItemSkirtAlinaMirageVariant18();
        CreateItemSkirtAlinaMirageVariant19();
        CreateItemSkirtAlinaMirageVariant2();
        CreateItemSkirtAlinaMirageVariant20();
        CreateItemSkirtAlinaMirageVariant21();
        CreateItemSkirtAlinaMirageVariant22();
        CreateItemSkirtAlinaMirageVariant23();
        CreateItemSkirtAlinaMirageVariant24();
        CreateItemSkirtAlinaMirageVariant25();
        CreateItemSkirtAlinaMirageVariant26();
        CreateItemSkirtAlinaMirageVariant27();
        CreateItemSkirtAlinaMirageVariant28();
        CreateItemSkirtAlinaMirageVariant29();
        CreateItemSkirtAlinaMirageVariant3();
        CreateItemSkirtAlinaMirageVariant30();
        CreateItemSkirtAlinaMirageVariant31();
        CreateItemSkirtAlinaMirageVariant32();
        CreateItemSkirtAlinaMirageVariant33();
        CreateItemSkirtAlinaMirageVariant34();
        CreateItemSkirtAlinaMirageVariant35();
        CreateItemSkirtAlinaMirageVariant36();
        CreateItemSkirtAlinaMirageVariant37();
        CreateItemSkirtAlinaMirageVariant38();
        CreateItemSkirtAlinaMirageVariant39();
        CreateItemSkirtAlinaMirageVariant4();
        CreateItemSkirtAlinaMirageVariant40();
        CreateItemSkirtAlinaMirageVariant41();
        CreateItemSkirtAlinaMirageVariant42();
        CreateItemSkirtAlinaMirageVariant43();
        CreateItemSkirtAlinaMirageVariant44();
        CreateItemSkirtAlinaMirageVariant45();
        CreateItemSkirtAlinaMirageVariant46();
        CreateItemSkirtAlinaMirageVariant47();
        CreateItemSkirtAlinaMirageVariant48();
        CreateItemSkirtAlinaMirageVariant49();
        CreateItemSkirtAlinaMirageVariant5();
        CreateItemSkirtAlinaMirageVariant50();
        CreateItemSkirtAlinaMirageVariant51();
        CreateItemSkirtAlinaMirageVariant52();
        CreateItemSkirtAlinaMirageVariant53();
        CreateItemSkirtAlinaMirageVariant54();
        CreateItemSkirtAlinaMirageVariant55();
        CreateItemSkirtAlinaMirageVariant6();
        CreateItemSkirtAlinaMirageVariant7();
        CreateItemSkirtAlinaMirageVariant8();
        CreateItemSkirtAlinaMirageVariant9();
        CreateItemSkirtPeggNebulaVariant1();
        CreateItemSkirtPeggNebulaVariant10();
        CreateItemSkirtPeggNebulaVariant11();
        CreateItemSkirtPeggNebulaVariant12();
        CreateItemSkirtPeggNebulaVariant13();
        CreateItemSkirtPeggNebulaVariant14();
        CreateItemSkirtPeggNebulaVariant15();
        CreateItemSkirtPeggNebulaVariant16();
        CreateItemSkirtPeggNebulaVariant17();
        CreateItemSkirtPeggNebulaVariant18();
        CreateItemSkirtPeggNebulaVariant19();
        CreateItemSkirtPeggNebulaVariant2();
        CreateItemSkirtPeggNebulaVariant20();
        CreateItemSkirtPeggNebulaVariant21();
        CreateItemSkirtPeggNebulaVariant22();
        CreateItemSkirtPeggNebulaVariant23();
        CreateItemSkirtPeggNebulaVariant24();
        CreateItemSkirtPeggNebulaVariant25();
        CreateItemSkirtPeggNebulaVariant26();
        CreateItemSkirtPeggNebulaVariant27();
        CreateItemSkirtPeggNebulaVariant28();
        CreateItemSkirtPeggNebulaVariant29();
        CreateItemSkirtPeggNebulaVariant3();
        CreateItemSkirtPeggNebulaVariant30();
        CreateItemSkirtPeggNebulaVariant31();
        CreateItemSkirtPeggNebulaVariant32();
        CreateItemSkirtPeggNebulaVariant33();
        CreateItemSkirtPeggNebulaVariant34();
        CreateItemSkirtPeggNebulaVariant35();
        CreateItemSkirtPeggNebulaVariant36();
        CreateItemSkirtPeggNebulaVariant37();
        CreateItemSkirtPeggNebulaVariant38();
        CreateItemSkirtPeggNebulaVariant39();
        CreateItemSkirtPeggNebulaVariant4();
        CreateItemSkirtPeggNebulaVariant40();
        CreateItemSkirtPeggNebulaVariant41();
        CreateItemSkirtPeggNebulaVariant42();
        CreateItemSkirtPeggNebulaVariant43();
        CreateItemSkirtPeggNebulaVariant44();
        CreateItemSkirtPeggNebulaVariant45();
        CreateItemSkirtPeggNebulaVariant46();
        CreateItemSkirtPeggNebulaVariant47();
        CreateItemSkirtPeggNebulaVariant48();
        CreateItemSkirtPeggNebulaVariant49();
        CreateItemSkirtPeggNebulaVariant5();
        CreateItemSkirtPeggNebulaVariant50();
        CreateItemSkirtPeggNebulaVariant51();
        CreateItemSkirtPeggNebulaVariant52();
        CreateItemSkirtPeggNebulaVariant53();
        CreateItemSkirtPeggNebulaVariant54();
        CreateItemSkirtPeggNebulaVariant55();
        CreateItemSkirtPeggNebulaVariant56();
        CreateItemSkirtPeggNebulaVariant57();
        CreateItemSkirtPeggNebulaVariant58();
        CreateItemSkirtPeggNebulaVariant59();
        CreateItemSkirtPeggNebulaVariant6();
        CreateItemSkirtPeggNebulaVariant60();
        CreateItemSkirtPeggNebulaVariant61();
        CreateItemSkirtPeggNebulaVariant62();
        CreateItemSkirtPeggNebulaVariant63();
        CreateItemSkirtPeggNebulaVariant64();
        CreateItemSkirtPeggNebulaVariant65();
        CreateItemSkirtPeggNebulaVariant66();
        CreateItemSkirtPeggNebulaVariant67();
        CreateItemSkirtPeggNebulaVariant68();
        CreateItemSkirtPeggNebulaVariant69();
        CreateItemSkirtPeggNebulaVariant7();
        CreateItemSkirtPeggNebulaVariant70();
        CreateItemSkirtPeggNebulaVariant71();
        CreateItemSkirtPeggNebulaVariant72();
        CreateItemSkirtPeggNebulaVariant73();
        CreateItemSkirtPeggNebulaVariant74();
        CreateItemSkirtPeggNebulaVariant75();
        CreateItemSkirtPeggNebulaVariant76();
        CreateItemSkirtPeggNebulaVariant77();
        CreateItemSkirtPeggNebulaVariant78();
        CreateItemSkirtPeggNebulaVariant79();
        CreateItemSkirtPeggNebulaVariant8();
        CreateItemSkirtPeggNebulaVariant80();
        CreateItemSkirtPeggNebulaVariant81();
        CreateItemSkirtPeggNebulaVariant82();
        CreateItemSkirtPeggNebulaVariant83();
        CreateItemSkirtPeggNebulaVariant84();
        CreateItemSkirtPeggNebulaVariant85();
        CreateItemSkirtPeggNebulaVariant86();
        CreateItemSkirtPeggNebulaVariant87();
        CreateItemSkirtPeggNebulaVariant88();
        CreateItemSkirtPeggNebulaVariant89();
        CreateItemSkirtPeggNebulaVariant9();
        CreateItemSkirtPeggNebulaVariant90();
        CreateItemSkirtPeggNebulaVariant91();
        CreateItemSkirtPeggNebulaVariant92();
        CreateItemSkirtPeggNebulaVariant93();
        CreateItemSkirtPeggNebulaVariant94();
        CreateItemSkirtPeggNebulaVariant95();
        CreateItemSkirtPeggNebulaVariant96();
        CreateItemSkirtPeggNebulaVariant97();
        CreateItemSkirtPeggNebulaVariant98();
        CreateItemSkirtPeggNebulaVariant99();
        CreateItemBlousePeruVerveVariant1();
        CreateItemBlousePeruVerveVariant2();
        CreateItemBlouseBoliviaVerveVariant1();
        CreateItemBlouseBoliviaVerveVariant2();
        CreateItemBlouseBoliviaVerveVariant3();
        CreateItemBlouseBoliviaVerveVariant4();
        CreateItemBlouseBoliviaVerveVariant5();
        CreateItemBlouseBoliviaVerveVariant6();
        CreateItemBlousePeruVerveVariant3();
        CreateItemBlousePeruVerveVariant4();
        CreateItemBlousePeggyNebulaVariant1();
        CreateItemBlousePeggyNebulaVariant2();
        CreateItemBlousePeggyNebulaVariant3();
        CreateItemBlousePeggyNebulaVariant4();
        CreateItemBlousePeggyNebulaVariant5();
        CreateItemBlousePeggyNebulaVariant6();
        CreateItemBlousePeggyNebulaVariant7();
        CreateItemBlousePeggyNebulaVariant8();
        CreateItemPantQuasarVariant1();
        CreateItemPantQuasarVariant10();
        CreateItemPantQuasarVariant11();
        CreateItemPantQuasarVariant12();
        CreateItemPantQuasarVariant13();
        CreateItemPantQuasarVariant14();
        CreateItemPantQuasarVariant15();
        CreateItemPantQuasarVariant16();
        CreateItemPantQuasarVariant17();
        CreateItemPantQuasarVariant18();
        CreateItemPantQuasarVariant19();
        CreateItemPantQuasarVariant2();
        CreateItemPantQuasarVariant3();
        CreateItemPantQuasarVariant4();
        CreateItemPantQuasarVariant5();
        CreateItemPantQuasarVariant6();
        CreateItemPantQuasarVariant7();
        CreateItemPantQuasarVariant8();
        CreateItemPantQuasarVariant9();
        CreateItemCarolinePulseVariant1();
        CreateItemCarolinePulseVariant2();
        CreateItemCarolinePulseVariant3();
        CreateItemCarolinePulseVariant4();
        CreateItemCarolinePulseVariant6();
        CreateItemJeansPantheon2Variant1();
        CreateItemJeansPantheon2Variant2();
        CreateItemJeansPantheon2Variant3();
        CreateItemJeansPantheon2Variant4();
        CreateItemJeansPantheon2Variant5();
        CreateItemJeansPantheon2Variant6();
        CreateItemJeansPantheon2Variant7();
        CreateItemPantBrendaPulse2Variant1();
        CreateItemPantBrendaPulse2Variant10();
        CreateItemPantBrendaPulse2Variant11();
        CreateItemPantBrendaPulse2Variant12();
        CreateItemPantBrendaPulse2Variant13();
        CreateItemPantBrendaPulse2Variant14();
        CreateItemPantBrendaPulse2Variant15();
        CreateItemPantBrendaPulse2Variant16();
        CreateItemPantBrendaPulse2Variant17();
        CreateItemPantBrendaPulse2Variant18();
        CreateItemPantBrendaPulse2Variant19();
        CreateItemPantBrendaPulse2Variant2();
        CreateItemPantBrendaPulse2Variant20();
        CreateItemPantBrendaPulse2Variant21();
        CreateItemPantBrendaPulse2Variant22();
        CreateItemPantBrendaPulse2Variant23();
        CreateItemPantBrendaPulse2Variant24();
        CreateItemPantBrendaPulse2Variant25();
        CreateItemPantBrendaPulse2Variant26();
        CreateItemPantBrendaPulse2Variant27();
        CreateItemPantBrendaPulse2Variant28();
        CreateItemPantBrendaPulse2Variant29();
        CreateItemPantBrendaPulse2Variant3();
        CreateItemPantBrendaPulse2Variant30();
        CreateItemPantBrendaPulse2Variant31();
        CreateItemPantBrendaPulse2Variant32();
        CreateItemPantBrendaPulse2Variant4();
        CreateItemPantBrendaPulse2Variant5();
        CreateItemPantBrendaPulse2Variant6();
        CreateItemPantBrendaPulse2Variant7();
        CreateItemPantBrendaPulse2Variant8();
        CreateItemPantBrendaPulse2Variant9();
        CreateItemShortsBermudaCapriDreamVariant1();
        CreateItemShortsBermudaCapriDreamVariant2();
        CreateItemShortsBermudaCapriDreamVariant3();
        CreateItemShortsBermudaCapriDreamVariant4();
        CreateItemShortsBermudaCapriDreamVariant5();
        CreateItemTshirtShirtRiftVariant1();
        CreateItemTshirtShirtRiftVariant2();
        CreateItemTshirtShirtRiftVariant3();
        CreateItemTshirtShirtRiftVariant4();
        CreateItemTshirtLotOpalVariant1();
        CreateItemTshirtLotOpalVariant2();
        CreateItemTshirtLotOpalVariant3();
        CreateItemTshirtLotOpalVariant4();
        CreateItemLongtopRhapsodyVariant1();
        CreateItemLongtopRhapsodyVariant2();
        CreateItemLongtopRhapsodyVariant3();
        CreateItemLongtopRhapsodyVariant4();
        CreateItemLongtopRhapsodyVariant5();
        CreateItemLongtopRhapsodyVariant6();
        CreateItemVestRadiantVariant1();
        CreateItemVestRadiantVariant10();
        CreateItemVestRadiantVariant11();
        CreateItemVestRadiantVariant12();
        CreateItemVestRadiantVariant2();
        CreateItemVestRadiantVariant3();
        CreateItemVestRadiantVariant4();
        CreateItemVestRadiantVariant5();
        CreateItemVestRadiantVariant6();
        CreateItemVestRadiantVariant7();
        CreateItemVestRadiantVariant8();
        CreateItemVestRadiantVariant9();
        CreateItemJacketNoirVariant1();
        CreateItemJacketNoirVariant2();
        CreateItemJacketNoirVariant3();
        CreateItemJacketNoirVariant4();
        CreateItemJacketNoirVariant5();
        CreateItemJacketNoirVariant6();
        CreateItemJacketNoirVariant7();
        CreateItemJacketNoirVariant8();
        CreateItemBlazerVortexVariant1();
        CreateItemBlazerVortexVariant2();
        CreateItemBlazerVortexVariant3();
        CreateItemBlazerVortexVariant4();
        CreateItemBlazerPeggyEpicVariant1();
        CreateItemBlazerPeggyEpicVariant10();
        CreateItemBlazerPeggyEpicVariant11();
        CreateItemBlazerPeggyEpicVariant2();
        CreateItemBlazerPeggyEpicVariant3();
        CreateItemBlazerPeggyEpicVariant4();
        CreateItemBlazerPeggyEpicVariant5();
        CreateItemBlazerPeggyEpicVariant6();
        CreateItemBlazerPeggyEpicVariant7();
        CreateItemBlazerPeggyEpicVariant8();
        CreateItemBlazerPeggyEpicVariant9();
        CreateItemJacketFurEdgeOdysseyVariant1();
        CreateItemJacketFurEdgeOdysseyVariant2();
        CreateItemJacketFurEdgeOdysseyVariant3();
        CreateItemJacketFurEdgeOdysseyVariant4();
        CreateItemJacketFurEdgeOdysseyVariant5();
        CreateItemJacketFurEdgeOdysseyVariant6();
        CreateItemJacketFurEdgeOdysseyVariant7();
        CreateItemJacketFurEdgeOdysseyVariant8();
        CreateItemDressWithoutSleevesObsidianVariant1();
        CreateItemDressWithoutSleevesObsidianVariant2();
        CreateItemDressWithoutSleevesObsidianVariant3();
        CreateItemDressWithoutSleevesObsidianVariant4();
        CreateItemDressWithoutSleevesObsidianVariant5();
        CreateItemDressWithoutSleevesObsidianVariant6();
        CreateItemDressWhimsyVariant1();
        CreateItemDressWhimsyVariant10();
        CreateItemDressWhimsyVariant11();
        CreateItemDressWhimsyVariant12();
        CreateItemDressWhimsyVariant13();
        CreateItemDressWhimsyVariant14();
        CreateItemDressWhimsyVariant15();
        CreateItemDressWhimsyVariant2();
        CreateItemDressWhimsyVariant3();
        CreateItemDressWhimsyVariant4();
        CreateItemDressWhimsyVariant5();
        CreateItemDressWhimsyVariant6();
        CreateItemDressWhimsyVariant7();
        CreateItemDressWhimsyVariant8();
        CreateItemDressWhimsyVariant9();
        CreateItemCostumeRiftVariant1();
        CreateItemCostumeRiftVariant2();
        CreateItemCostumeRiftVariant3();
        CreateItemCostumeRiftVariant4();
        CreateItemCostumeEpicVariant1();
        CreateItemCostumeEpicVariant2();
        CreateItemCostumeEpicVariant3();
        CreateItemCostumeEpicVariant4();
        CreateItemSetPeggyNebulaVariant1();
        CreateItemSetPeggyNebulaVariant2();
        CreateItemSetPeggyNebulaVariant3();
        CreateItemSetPeggyNebulaVariant4();
        CreateItemCostumeEleganceMirageVariant1();
        CreateItemCostumeEleganceMirageVariant2();
        CreateItemCostumeEleganceMirageVariant3();
        CreateItemCostumeEleganceMirageVariant4();
        CreateItemCostumeEleganceMirageVariant5();
        CreateItemSwimsuitOutdoorVariant1();
        CreateItemSwimsuitOutdoorVariant2();
        CreateItemSwimsuitOutdoorVariant3();
        CreateItemSwimsuitOutdoorVariant4();
        CreateItemSwimsuitOutdoorVariant5();
        CreateItemSwimsuitOutdoorVariant6();
        CreateItemSwimsuitOutdoorVariant7();
        CreateItemSwimsuitOutdoorVariant8();
        CreateItemSwimsuitOutdoorVariant9();
        CreateItemSwimsuitRiftVariant1();
        CreateItemSwimsuitRiftVariant10();
        CreateItemSwimsuitRiftVariant11();
        CreateItemSwimsuitRiftVariant12();
        CreateItemSwimsuitRiftVariant13();
        CreateItemSwimsuitRiftVariant14();
        CreateItemSwimsuitRiftVariant15();
        CreateItemSwimsuitRiftVariant2();
        CreateItemSwimsuitRiftVariant3();
        CreateItemSwimsuitRiftVariant4();
        CreateItemSwimsuitRiftVariant5();
        CreateItemSwimsuitRiftVariant6();
        CreateItemSwimsuitRiftVariant7();
        CreateItemSwimsuitRiftVariant8();
        CreateItemSwimsuitRiftVariant9();
        CreateItemBodyZestVariant1();
        CreateItemBodyZestVariant10();
        CreateItemBodyZestVariant11();
        CreateItemBodyZestVariant12();
        CreateItemBodyZestVariant13();
        CreateItemBodyZestVariant14();
        CreateItemBodyZestVariant15();
        CreateItemBodyZestVariant16();
        CreateItemBodyZestVariant17();
        CreateItemBodyZestVariant18();
        CreateItemBodyZestVariant19();
        CreateItemBodyZestVariant2();
        CreateItemBodyZestVariant20();
        CreateItemBodyZestVariant21();
        CreateItemBodyZestVariant22();
        CreateItemBodyZestVariant23();
        CreateItemBodyZestVariant24();
        CreateItemBodyZestVariant25();
        CreateItemBodyZestVariant26();
        CreateItemBodyZestVariant27();
        CreateItemBodyZestVariant28();
        CreateItemBodyZestVariant29();
        CreateItemBodyZestVariant3();
        CreateItemBodyZestVariant30();
        CreateItemBodyZestVariant31();
        CreateItemBodyZestVariant4();
        CreateItemBodyZestVariant5();
        CreateItemBodyZestVariant6();
        CreateItemBodyZestVariant7();
        CreateItemBodyZestVariant8();
        CreateItemBodyZestVariant9();
        CreateItemWalkiePetalVariant1();
        CreateItemWalkiePetalVariant2();
        CreateItemWalkiePetalVariant3();
        CreateItemBagRhapsodyVariant10();
        CreateItemBagRhapsodyVariant11();
        CreateItemBagRhapsodyVariant12();
        CreateItemBagRhapsodyVariant17();
        CreateItemBagRhapsodyVariant18();
        CreateItemBagRhapsodyVariant9();
        CreateItemStableSilverRingElysiumVariant1();
        CreateItemStableSilverRingElysiumVariant10();
        CreateItemStableSilverRingElysiumVariant11();
        CreateItemStableSilverRingElysiumVariant2();
        CreateItemStableSilverRingElysiumVariant3();
        CreateItemStableSilverRingElysiumVariant4();
        CreateItemStableSilverRingElysiumVariant5();
        CreateItemStableSilverRingElysiumVariant6();
        CreateItemStableSilverRingElysiumVariant7();
        CreateItemStableSilverRingElysiumVariant8();
        CreateItemStableSilverRingElysiumVariant9();
        CreateItemRingDreamVariant1();
        CreateItemRingDreamVariant10();
        CreateItemRingDreamVariant11();
        CreateItemRingDreamVariant12();
        CreateItemRingDreamVariant13();
        CreateItemRingDreamVariant14();
        CreateItemRingDreamVariant15();
        CreateItemRingDreamVariant16();
        CreateItemRingDreamVariant17();
        CreateItemRingDreamVariant18();
        CreateItemRingDreamVariant19();
        CreateItemRingDreamVariant2();
        CreateItemRingDreamVariant20();
        CreateItemRingDreamVariant21();
        CreateItemRingDreamVariant22();
        CreateItemRingDreamVariant23();
        CreateItemRingDreamVariant24();
        CreateItemRingDreamVariant25();
        CreateItemRingDreamVariant26();
        CreateItemRingDreamVariant27();
        CreateItemRingDreamVariant28();
        CreateItemRingDreamVariant29();
        CreateItemRingDreamVariant3();
        CreateItemRingDreamVariant4();
        CreateItemRingDreamVariant5();
        CreateItemRingDreamVariant6();
        CreateItemRingDreamVariant7();
        CreateItemRingDreamVariant8();
        CreateItemRingDreamVariant9();
        CreateItemWomensShoesEleganceMirageVariant1();
        CreateItemWomensShoesEleganceMirageVariant2();
        CreateItemWomensShoesEleganceMirageVariant3();
        CreateItemShirtPatternedMytikasVariant1();
        CreateItemShirtPatternedMytikasVariant10();
        CreateItemShirtPatternedMytikasVariant11();
        CreateItemShirtPatternedMytikasVariant12();
        CreateItemShirtPatternedMytikasVariant13();
        CreateItemShirtPatternedMytikasVariant14();
        CreateItemShirtPatternedMytikasVariant15();
        CreateItemShirtPatternedMytikasVariant16();
        CreateItemShirtPatternedMytikasVariant17();
        CreateItemShirtPatternedMytikasVariant18();
        CreateItemShirtPatternedMytikasVariant19();
        CreateItemShirtPatternedMytikasVariant2();
        CreateItemShirtPatternedMytikasVariant20();
        CreateItemShirtPatternedMytikasVariant21();
        CreateItemShirtPatternedMytikasVariant22();
        CreateItemShirtPatternedMytikasVariant23();
        CreateItemShirtPatternedMytikasVariant3();
        CreateItemShirtPatternedMytikasVariant4();
        CreateItemShirtPatternedMytikasVariant5();
        CreateItemShirtPatternedMytikasVariant6();
        CreateItemShirtPatternedMytikasVariant7();
        CreateItemShirtPatternedMytikasVariant8();
        CreateItemShirtPatternedMytikasVariant9();
        CreateItemShirtMytikasVariant1();
        CreateItemShirtMytikasVariant10();
        CreateItemShirtMytikasVariant11();
        CreateItemShirtMytikasVariant12();
        CreateItemShirtMytikasVariant13();
        CreateItemShirtMytikasVariant14();
        CreateItemShirtMytikasVariant15();
        CreateItemShirtMytikasVariant16();
        CreateItemShirtMytikasVariant17();
        CreateItemShirtMytikasVariant18();
        CreateItemShirtMytikasVariant19();
        CreateItemShirtMytikasVariant2();
        CreateItemShirtMytikasVariant20();
        CreateItemShirtMytikasVariant21();
        CreateItemShirtMytikasVariant22();
        CreateItemShirtMytikasVariant3();
        CreateItemShirtMytikasVariant4();
        CreateItemShirtMytikasVariant5();
        CreateItemShirtMytikasVariant6();
        CreateItemShirtMytikasVariant7();
        CreateItemShirtMytikasVariant8();
        CreateItemShirtMytikasVariant9();
        CreateItemShirtPatternedRetroMytikasVariant1();
        CreateItemShirtPatternedRetroMytikasVariant10();
        CreateItemShirtPatternedRetroMytikasVariant11();
        CreateItemShirtPatternedRetroMytikasVariant2();
        CreateItemShirtPatternedRetroMytikasVariant3();
        CreateItemShirtPatternedRetroMytikasVariant4();
        CreateItemShirtPatternedRetroMytikasVariant5();
        CreateItemShirtPatternedRetroMytikasVariant6();
        CreateItemShirtPatternedRetroMytikasVariant7();
        CreateItemShirtPatternedRetroMytikasVariant8();
        CreateItemShirtPatternedRetroMytikasVariant9();
        CreateItemShirtStretchMytikasVariant1();
        CreateItemShirtStretchMytikasVariant10();
        CreateItemShirtStretchMytikasVariant11();
        CreateItemShirtStretchMytikasVariant12();
        CreateItemShirtStretchMytikasVariant13();
        CreateItemShirtStretchMytikasVariant14();
        CreateItemShirtStretchMytikasVariant15();
        CreateItemShirtStretchMytikasVariant16();
        CreateItemShirtStretchMytikasVariant17();
        CreateItemShirtStretchMytikasVariant18();
        CreateItemShirtStretchMytikasVariant19();
        CreateItemShirtStretchMytikasVariant2();
        CreateItemShirtStretchMytikasVariant20();
        CreateItemShirtStretchMytikasVariant21();
        CreateItemShirtStretchMytikasVariant22();
        CreateItemShirtStretchMytikasVariant3();
        CreateItemShirtStretchMytikasVariant4();
        CreateItemShirtStretchMytikasVariant5();
        CreateItemShirtStretchMytikasVariant6();
        CreateItemShirtStretchMytikasVariant7();
        CreateItemShirtStretchMytikasVariant8();
        CreateItemShirtStretchMytikasVariant9();
        CreateItemShirtFinePatternMytikasVariant1();
        CreateItemShirtFinePatternMytikasVariant10();
        CreateItemShirtFinePatternMytikasVariant11();
        CreateItemShirtFinePatternMytikasVariant12();
        CreateItemShirtFinePatternMytikasVariant13();
        CreateItemShirtFinePatternMytikasVariant14();
        CreateItemShirtFinePatternMytikasVariant15();
        CreateItemShirtFinePatternMytikasVariant16();
        CreateItemShirtFinePatternMytikasVariant17();
        CreateItemShirtFinePatternMytikasVariant18();
        CreateItemShirtFinePatternMytikasVariant19();
        CreateItemShirtFinePatternMytikasVariant2();
        CreateItemShirtFinePatternMytikasVariant20();
        CreateItemShirtFinePatternMytikasVariant21();
        CreateItemShirtFinePatternMytikasVariant22();
        CreateItemShirtFinePatternMytikasVariant3();
        CreateItemShirtFinePatternMytikasVariant4();
        CreateItemShirtFinePatternMytikasVariant5();
        CreateItemShirtFinePatternMytikasVariant6();
        CreateItemShirtFinePatternMytikasVariant7();
        CreateItemShirtFinePatternMytikasVariant8();
        CreateItemShirtFinePatternMytikasVariant9();
        CreateItemPumpsStellarVariant1();
        CreateItemPumpsStellarVariant10();
        CreateItemPumpsStellarVariant11();
        CreateItemPumpsStellarVariant12();
        CreateItemPumpsStellarVariant13();
        CreateItemPumpsStellarVariant14();
        CreateItemPumpsStellarVariant15();
        CreateItemPumpsStellarVariant16();
        CreateItemPumpsStellarVariant17();
        CreateItemPumpsStellarVariant18();
        CreateItemPumpsStellarVariant19();
        CreateItemPumpsStellarVariant2();
        CreateItemPumpsStellarVariant20();
        CreateItemPumpsStellarVariant21();
        CreateItemPumpsStellarVariant22();
        CreateItemPumpsStellarVariant23();
        CreateItemPumpsStellarVariant24();
        CreateItemPumpsStellarVariant25();
        CreateItemPumpsStellarVariant26();
        CreateItemPumpsStellarVariant27();
        CreateItemPumpsStellarVariant28();
        CreateItemPumpsStellarVariant29();
        CreateItemPumpsStellarVariant3();
        CreateItemPumpsStellarVariant30();
        CreateItemPumpsStellarVariant31();
        CreateItemPumpsStellarVariant32();
        CreateItemPumpsStellarVariant33();
        CreateItemPumpsStellarVariant4();
        CreateItemPumpsStellarVariant5();
        CreateItemPumpsStellarVariant6();
        CreateItemPumpsStellarVariant7();
        CreateItemPumpsStellarVariant8();
        CreateItemPumpsStellarVariant9();
        CreateItemMensSuitSimonZephyrVariant1();
        CreateItemMensSuitSimonZephyrVariant10();
        CreateItemMensSuitSimonZephyrVariant11();
        CreateItemMensSuitSimonZephyrVariant2();
        CreateItemMensSuitSimonZephyrVariant3();
        CreateItemMensSuitSimonZephyrVariant4();
        CreateItemMensSuitSimonZephyrVariant5();
        CreateItemMensSuitSimonZephyrVariant6();
        CreateItemMensSuitSimonZephyrVariant7();
        CreateItemMensSuitSimonZephyrVariant8();
        CreateItemMensSuitSimonZephyrVariant9();
        CreateItemPulloverDidrickZeohyrVariant1();
        CreateItemPulloverDidrickZeohyrVariant2();
        CreateItemPulloverDidrickZeohyrVariant3();
        CreateItemPulloverDidrickZeohyrVariant4();
        CreateItemPulloverDidrickZeohyrVariant5();
        CreateItemPulloverDidrickZeohyrVariant6();
        CreateItemMensSuitFlintZephyrVariant1();
        CreateItemMensSuitFlintZephyrVariant10();
        CreateItemMensSuitFlintZephyrVariant11();
        CreateItemMensSuitFlintZephyrVariant12();
        CreateItemMensSuitFlintZephyrVariant13();
        CreateItemMensSuitFlintZephyrVariant14();
        CreateItemMensSuitFlintZephyrVariant2();
        CreateItemMensSuitFlintZephyrVariant3();
        CreateItemMensSuitFlintZephyrVariant4();
        CreateItemMensSuitFlintZephyrVariant5();
        CreateItemMensSuitFlintZephyrVariant6();
        CreateItemMensSuitFlintZephyrVariant7();
        CreateItemMensSuitFlintZephyrVariant8();
        CreateItemMensSuitFlintZephyrVariant9();
        CreateItemCardiganDwayneZephyrVariant1();
        CreateItemCardiganDwayneZephyrVariant2();
        CreateItemCardiganDwayneZephyrVariant3();
        CreateItemCardiganDwayneZephyrVariant4();
        CreateItemCardiganDwayneZephyrVariant5();
        CreateItemCardiganDwayneZephyrVariant6();
        CreateItemShirtElvioZephyrVariant1();
        CreateItemShirtElvioZephyrVariant2();
        CreateItemShirtElvioZephyrVariant3();
        CreateItemShirtElvioZephyrVariant4();
        CreateItemShirtElvioZephyrVariant5();
        CreateItemShirtElvioZephyrVariant6();
        CreateItemShirtElvioZephyrVariant7();
        CreateItemShirtElvioZephyrVariant8();
        CreateItemShirtElvioZephyrVariant9();
        CreateItemShirtBlackLineBusinessZephyrVariant1();
        CreateItemShirtBlackLineBusinessZephyrVariant2();
        CreateItemShirtBlackLineBusinessZephyrVariant3();
        CreateItemShirtBlackLineBusinessZephyrVariant4();
        CreateItemShirtBlackLineBusinessZephyrVariant5();
        CreateItemBlouseCarmenHarmonicVariant1();
        CreateItemBlouseCarmenHarmonicVariant10();
        CreateItemBlouseCarmenHarmonicVariant11();
        CreateItemBlouseCarmenHarmonicVariant12();
        CreateItemBlouseCarmenHarmonicVariant2();
        CreateItemBlouseCarmenHarmonicVariant3();
        CreateItemBlouseCarmenHarmonicVariant4();
        CreateItemBlouseCarmenHarmonicVariant5();
        CreateItemBlouseCarmenHarmonicVariant6();
        CreateItemBlouseCarmenHarmonicVariant7();
        CreateItemBlouseCarmenHarmonicVariant8();
        CreateItemBlouseCarmenHarmonicVariant9();
        CreateItemMenRugbySocksVelourVariant1();
        CreateItemMenRugbySocksVelourVariant2();
        CreateItemMenRugbySocksVelourVariant3();
        CreateItemPocketSquareEonVariant1();
        CreateItemBlackLeatherShoeCrystalVariant1();
        CreateItemBlackLeatherShoeCrystalVariant2();
        CreateItemBlackLeatherShoeCrystalVariant3();
        CreateItemBlackLeatherShoeCrystalVariant4();
        CreateItemBlackLeatherShoeCrystalVariant5();
        CreateItemBlackLeatherShoeCrystalVariant6();
        CreateItemBlackLeatherShoeCrystalVariant7();
        CreateItemBlackLeatherShoeCrystalVariant8();
        CreateItemNecktieSlimMytikasVariant1();
        CreateItemNecktieSlimMytikasVariant2();
        CreateItemShirtFinePatternParenMytikasVariant1();
        CreateItemShirtFinePatternParenMytikasVariant2();
        CreateItemShirtFinePatternParenMytikasVariant3();
        CreateItemShirtFinePatternParenMytikasVariant4();
        CreateItemShirtFinePatternParenMytikasVariant5();
        CreateItemShirtFinePatternParenMytikasVariant6();
        CreateItemShirtFinePatternParenMytikasVariant7();
        CreateItemShirtFinePatternParenMytikasVariant8();
        CreateItemShirtBlueCollarMytikasVariant1();
        CreateItemShirtBlueCollarMytikasVariant2();
        CreateItemShirtBlueCollarMytikasVariant3();
        CreateItemShirtBlueCollarMytikasVariant4();
        CreateItemShirtBlueCollarMytikasVariant5();
        CreateItemShirtBlueCollarMytikasVariant6();
        CreateItemShirtBlueCollarMytikasVariant7();
        CreateItemShirtBlueCollarMytikasVariant8();
        CreateItemShirtSuperSlimMytikasVariant1();
        CreateItemShirtSuperSlimMytikasVariant2();
        CreateItemShirtSuperSlimMytikasVariant3();
        CreateItemShirtSuperSlimMytikasVariant4();
        CreateItemShirtSuperSlimMytikasVariant5();
        CreateItemShirtSuperSlimMytikasVariant6();
        CreateItemShirtSuperSlimMytikasVariant7();
        CreateItemShirtSuperSlimMytikasVariant8();
        CreateItemSoftSocksNovaVariant1();
        CreateItemSoftSocksNovaVariant2();
        CreateItemSoftSocksNovaVariant3();
        CreateItemSoftSocksNovaVariant4();
        CreateItemSoftSocksNovaVariant5();
        CreateItemSoftSocksNovaVariant6();
        CreateItemSoftSocksNovaVariant7();
        CreateItemSoftSocksNovaVariant8();
        CreateItemSoftSocksNovaVariant9();
        CreateItemSportQuarterNovaVariant1();
        CreateItemSportQuarterNovaVariant2();
        CreateItemSportQuarterNovaVariant3();
        CreateItemSportQuarter3PairNovaVariant1();
        CreateItemSportQuarter3PairNovaVariant2();
        CreateItemSportQuarter3PairNovaVariant3();
        CreateItemSportSocksNovaVariant1();
        CreateItemSportSocksNovaVariant2();
        CreateItemSportSocksNovaVariant3();
        CreateItemDressMerleMystiqueVariant1();
        CreateItemDressMerleMystiqueVariant2();
        CreateItemDressMerleMystiqueVariant3();
        CreateItemDressMerleMystiqueVariant4();
        CreateItemFootballShoeRhapsodyVariant1();
        CreateItemFootballShoeRhapsodyVariant10();
        CreateItemFootballShoeRhapsodyVariant11();
        CreateItemFootballShoeRhapsodyVariant12();
        CreateItemFootballShoeRhapsodyVariant2();
        CreateItemFootballShoeRhapsodyVariant3();
        CreateItemFootballShoeRhapsodyVariant4();
        CreateItemFootballShoeRhapsodyVariant5();
        CreateItemFootballShoeRhapsodyVariant6();
        CreateItemFootballShoeRhapsodyVariant7();
        CreateItemFootballShoeRhapsodyVariant8();
        CreateItemFootballShoeRhapsodyVariant9();
        CreateItemTreckingShoeRadiantVariant1();
        CreateItemTreckingShoeRadiantVariant10();
        CreateItemTreckingShoeRadiantVariant11();
        CreateItemTreckingShoeRadiantVariant12();
        CreateItemTreckingShoeRadiantVariant13();
        CreateItemTreckingShoeRadiantVariant14();
        CreateItemTreckingShoeRadiantVariant15();
        CreateItemTreckingShoeRadiantVariant16();
        CreateItemTreckingShoeRadiantVariant17();
        CreateItemTreckingShoeRadiantVariant18();
        CreateItemTreckingShoeRadiantVariant19();
        CreateItemTreckingShoeRadiantVariant2();
        CreateItemTreckingShoeRadiantVariant20();
        CreateItemTreckingShoeRadiantVariant21();
        CreateItemTreckingShoeRadiantVariant22();
        CreateItemTreckingShoeRadiantVariant23();
        CreateItemTreckingShoeRadiantVariant24();
        CreateItemTreckingShoeRadiantVariant3();
        CreateItemTreckingShoeRadiantVariant4();
        CreateItemTreckingShoeRadiantVariant5();
        CreateItemTreckingShoeRadiantVariant6();
        CreateItemTreckingShoeRadiantVariant7();
        CreateItemTreckingShoeRadiantVariant8();
        CreateItemTreckingShoeRadiantVariant9();
        CreateItemShoeBerndRadiantVariant1();
        CreateItemShoeBerndRadiantVariant2();
        CreateItemShoeBerndRadiantVariant3();
        CreateItemShoeBerndRadiantVariant4();
        CreateItemShoeBerndRadiantVariant5();
        CreateItemShoeBerndRadiantVariant6();
        CreateItemShoeBerndRadiantVariant7();
        CreateItemShoeBerndRadiantVariant8();
        CreateItemShoeBerndRadiantVariant9();
        CreateItemTwitchUnisexChromaVariant1();
        CreateItemTwitchUnisexChromaVariant10();
        CreateItemTwitchUnisexChromaVariant11();
        CreateItemTwitchUnisexChromaVariant12();
        CreateItemTwitchUnisexChromaVariant13();
        CreateItemTwitchUnisexChromaVariant14();
        CreateItemTwitchUnisexChromaVariant15();
        CreateItemTwitchUnisexChromaVariant2();
        CreateItemTwitchUnisexChromaVariant3();
        CreateItemTwitchUnisexChromaVariant4();
        CreateItemTwitchUnisexChromaVariant5();
        CreateItemTwitchUnisexChromaVariant6();
        CreateItemTwitchUnisexChromaVariant7();
        CreateItemTwitchUnisexChromaVariant8();
        CreateItemTwitchUnisexChromaVariant9();
        CreateItemShirtKoutureVariant1();
        CreateItemShirtKoutureVariant10();
        CreateItemShirtKoutureVariant2();
        CreateItemShirtKoutureVariant3();
        CreateItemShirtKoutureVariant4();
        CreateItemShirtKoutureVariant5();
        CreateItemShirtKoutureVariant6();
        CreateItemShirtKoutureVariant7();
        CreateItemShirtKoutureVariant8();
        CreateItemShirtKoutureVariant9();
        CreateItemPantCipherVariant1();
        CreateItemPantCipherVariant2();
        CreateItemPantCipherVariant3();
        CreateItemPantCipherVariant4();
        CreateItemPantCipherVariant5();
        CreateItemPantCipherVariant6();
        CreateItemPantCipherVariant7();
        CreateItemPantCipherVariant8();
        CreateItemDungareesEchoVariant1();
        CreateItemDungareesEchoVariant2();
        CreateItemDungareesEchoVariant3();
        CreateItemDungareesEchoVariant4();
        CreateItemDungareesEchoVariant5();
        CreateItemDungareesEchoVariant6();
        CreateItemDungareesEchoVariant7();
        CreateItemDungareesEchoVariant8();
        CreateItemDunagreesMosaicVariant1();
        CreateItemDunagreesMosaicVariant10();
        CreateItemDunagreesMosaicVariant11();
        CreateItemDunagreesMosaicVariant12();
        CreateItemDunagreesMosaicVariant2();
        CreateItemDunagreesMosaicVariant3();
        CreateItemDunagreesMosaicVariant4();
        CreateItemDunagreesMosaicVariant5();
        CreateItemDunagreesMosaicVariant6();
        CreateItemDunagreesMosaicVariant7();
        CreateItemDunagreesMosaicVariant8();
        CreateItemDunagreesMosaicVariant9();
        CreateItemJeansVividVariant1();
        CreateItemJeansVividVariant10();
        CreateItemJeansVividVariant11();
        CreateItemJeansVividVariant12();
        CreateItemJeansVividVariant13();
        CreateItemJeansVividVariant14();
        CreateItemJeansVividVariant15();
        CreateItemJeansVividVariant16();
        CreateItemJeansVividVariant17();
        CreateItemJeansVividVariant18();
        CreateItemJeansVividVariant19();
        CreateItemJeansVividVariant2();
        CreateItemJeansVividVariant20();
        CreateItemJeansVividVariant21();
        CreateItemJeansVividVariant22();
        CreateItemJeansVividVariant23();
        CreateItemJeansVividVariant24();
        CreateItemJeansVividVariant25();
        CreateItemJeansVividVariant26();
        CreateItemJeansVividVariant27();
        CreateItemJeansVividVariant28();
        CreateItemJeansVividVariant29();
        CreateItemJeansVividVariant3();
        CreateItemJeansVividVariant30();
        CreateItemJeansVividVariant31();
        CreateItemJeansVividVariant32();
        CreateItemJeansVividVariant33();
        CreateItemJeansVividVariant34();
        CreateItemJeansVividVariant35();
        CreateItemJeansVividVariant36();
        CreateItemJeansVividVariant37();
        CreateItemJeansVividVariant4();
        CreateItemJeansVividVariant5();
        CreateItemJeansVividVariant6();
        CreateItemJeansVividVariant7();
        CreateItemJeansVividVariant8();
        CreateItemJeansVividVariant9();
        CreateItemLeeNevadalVanguardVariant1();
        CreateItemLeeNevadalVanguardVariant2();
        CreateItemLeeNevadalVanguardVariant3();
        CreateItemLeeNevadalVanguardVariant4();
        CreateItemLeeNevadalVanguardVariant5();
        CreateItemLeeNevadalVanguardVariant6();
        CreateItemLeeNevadalVanguardVariant7();
        CreateItemLeeNevadalVanguardVariant8();
        CreateItemLeePhoenixVanguardVariant1();
        CreateItemLeePhoenixVanguardVariant2();
        CreateItemLeePhoenixVanguardVariant3();
        CreateItemLeePhoenixVanguardVariant4();
        CreateItemLeePhoenixVanguardVariant5();
        CreateItemLeePhoenixVanguardVariant6();
        CreateItemLeeBrooklynVanguardVariant1();
        CreateItemLeeBrooklynVanguardVariant2();
        CreateItemLeeBrooklynVanguardVariant3();
        CreateItemLeeBrooklynVanguardVariant4();
        CreateItemLeeBrooklynVanguardVariant5();
        CreateItemLeeBrooklynVanguardVariant6();
        CreateItemLeeBrooklynVanguardVariant7();
        CreateItemLeeBrooklynVanguardVariant8();
        CreateItemLeeArizonaVanguardVariant1();
        CreateItemLeeArizonaVanguardVariant2();
        CreateItemLeeArizonaVanguardVariant3();
        CreateItemLeeArizonaVanguardVariant4();
        CreateItemLeeArizonaVanguardVariant5();
        CreateItemLeeArizonaVanguardVariant6();
        CreateItemWorkJacketMosaicVariant1();
        CreateItemWorkJacketMosaicVariant10();
        CreateItemWorkJacketMosaicVariant11();
        CreateItemWorkJacketMosaicVariant12();
        CreateItemWorkJacketMosaicVariant2();
        CreateItemWorkJacketMosaicVariant3();
        CreateItemWorkJacketMosaicVariant4();
        CreateItemWorkJacketMosaicVariant5();
        CreateItemWorkJacketMosaicVariant6();
        CreateItemWorkJacketMosaicVariant7();
        CreateItemWorkJacketMosaicVariant8();
        CreateItemWorkJacketMosaicVariant9();
        CreateItemPulloverEtherealVariant1();
        CreateItemPulloverEtherealVariant10();
        CreateItemPulloverEtherealVariant11();
        CreateItemPulloverEtherealVariant12();
        CreateItemPulloverEtherealVariant13();
        CreateItemPulloverEtherealVariant14();
        CreateItemPulloverEtherealVariant15();
        CreateItemPulloverEtherealVariant16();
        CreateItemPulloverEtherealVariant17();
        CreateItemPulloverEtherealVariant2();
        CreateItemPulloverEtherealVariant3();
        CreateItemPulloverEtherealVariant4();
        CreateItemPulloverEtherealVariant5();
        CreateItemPulloverEtherealVariant6();
        CreateItemPulloverEtherealVariant7();
        CreateItemPulloverEtherealVariant8();
        CreateItemPulloverEtherealVariant9();
        CreateItemSweatshirtEtherealVariant1();
        CreateItemSweatshirtEtherealVariant2();
        CreateItemSweatshirtEtherealVariant3();
        CreateItemSweatshirtEtherealVariant4();
        CreateItemTShirtRhapsodyVariant1();
        CreateItemTShirtRhapsodyVariant2();
        CreateItemTShirtRhapsodyVariant3();
        CreateItemTShirtRhapsodyVariant4();
        CreateItemTShirtRhapsodyVariant5();
        CreateItemTShirtRhapsodyVariant6();
        CreateItemTShirtRhapsodyVariant7();
        CreateItemTShirtRhapsodyVariant8();
        CreateItemTShirtRhapsodyVariant9();
        CreateItemBlousonRadiantVariant1();
        CreateItemBlousonRadiantVariant2();
        CreateItemBlousonRadiantVariant3();
        CreateItemVestOutdoorVariant1();
        CreateItemVestOutdoorVariant2();
        CreateItemVestOutdoorVariant3();
        CreateItemVestOutdoorVariant4();
        CreateItemVestOutdoorVariant5();
        CreateItemVestOutdoorVariant6();
        CreateItemVestOutdoorVariant7();
        CreateItemVestOutdoorVariant8();
        CreateItemVestOutdoorVariant9();
        CreateItemWildbockJankerNexusVariant1();
        CreateItemWildbockJankerNexusVariant10();
        CreateItemWildbockJankerNexusVariant11();
        CreateItemWildbockJankerNexusVariant2();
        CreateItemWildbockJankerNexusVariant3();
        CreateItemWildbockJankerNexusVariant4();
        CreateItemWildbockJankerNexusVariant5();
        CreateItemWildbockJankerNexusVariant6();
        CreateItemWildbockJankerNexusVariant7();
        CreateItemWildbockJankerNexusVariant8();
        CreateItemWildbockJankerNexusVariant9();
        CreateItemSaccoJankerWhimsyVariant1();
        CreateItemSaccoJankerWhimsyVariant2();
        CreateItemSaccoJankerWhimsyVariant3();
        CreateItemSaccoJankerWhimsyVariant4();
        CreateItemSaccoJankerWhimsyVariant5();
        CreateItemSaccoJankerWhimsyVariant6();
        CreateItemHandShoeParisSynergyVariant1();
        CreateItemHandShoeParisSynergyVariant2();
        CreateItemHandShoeParisSynergyVariant4();
        CreateItemHandShoeParisSynergyVariant5();
        CreateItemTieScarfVariant1();
        CreateItemTieScarfVariant2();
        CreateItemSkiJacketNouveauVariant1();
        CreateItemSkiJacketNouveauVariant10();
        CreateItemSkiJacketNouveauVariant11();
        CreateItemSkiJacketNouveauVariant12();
        CreateItemSkiJacketNouveauVariant2();
        CreateItemSkiJacketNouveauVariant3();
        CreateItemSkiJacketNouveauVariant4();
        CreateItemSkiJacketNouveauVariant5();
        CreateItemSkiJacketNouveauVariant6();
        CreateItemSkiJacketNouveauVariant7();
        CreateItemSkiJacketNouveauVariant8();
        CreateItemSkiJacketNouveauVariant9();
        CreateItemSkiPantNouveauVariant1();
        CreateItemSkiPantNouveauVariant10();
        CreateItemSkiPantNouveauVariant11();
        CreateItemSkiPantNouveauVariant12();
        CreateItemSkiPantNouveauVariant2();
        CreateItemSkiPantNouveauVariant3();
        CreateItemSkiPantNouveauVariant4();
        CreateItemSkiPantNouveauVariant5();
        CreateItemSkiPantNouveauVariant6();
        CreateItemSkiPantNouveauVariant7();
        CreateItemSkiPantNouveauVariant8();
        CreateItemSkiPantNouveauVariant9();
        CreateItemSkiKombiNouveauVariant1();
        CreateItemSkiKombiNouveauVariant10();
        CreateItemSkiKombiNouveauVariant11();
        CreateItemSkiKombiNouveauVariant12();
        CreateItemSkiKombiNouveauVariant2();
        CreateItemSkiKombiNouveauVariant3();
        CreateItemSkiKombiNouveauVariant4();
        CreateItemSkiKombiNouveauVariant5();
        CreateItemSkiKombiNouveauVariant6();
        CreateItemSkiKombiNouveauVariant7();
        CreateItemSkiKombiNouveauVariant8();
        CreateItemSkiKombiNouveauVariant9();
        CreateItemBlazerStructuredKnitOdyseeVariant1();
        CreateItemBlazerStructuredKnitOdyseeVariant2();
        CreateItemBlazerStructuredKnitOdyseeVariant3();
        CreateItemBlazerStructuredKnitOdyseeVariant4();
        CreateItemBlazerStructuredKnitOdyseeVariant5();
        CreateItemBlazerStructuredKnitOdyseeVariant6();
        CreateItemShirtModernFitKentMytikasVariant1();
        CreateItemShirtModernFitKentMytikasVariant10();
        CreateItemShirtModernFitKentMytikasVariant11();
        CreateItemShirtModernFitKentMytikasVariant12();
        CreateItemShirtModernFitKentMytikasVariant13();
        CreateItemShirtModernFitKentMytikasVariant14();
        CreateItemShirtModernFitKentMytikasVariant15();
        CreateItemShirtModernFitKentMytikasVariant16();
        CreateItemShirtModernFitKentMytikasVariant2();
        CreateItemShirtModernFitKentMytikasVariant3();
        CreateItemShirtModernFitKentMytikasVariant4();
        CreateItemShirtModernFitKentMytikasVariant5();
        CreateItemShirtModernFitKentMytikasVariant6();
        CreateItemShirtModernFitKentMytikasVariant7();
        CreateItemShirtModernFitKentMytikasVariant8();
        CreateItemShirtModernFitKentMytikasVariant9();
        CreateItemHatStellarVariant1();
        CreateItemHatStellarVariant2();
        CreateItemHatStellarVariant3();
        CreateItemHatStellarVariant4();
        CreateItemHatStellarVariant5();
        CreateItemHatStellarVariant6();
        CreateItemHatStellarVariant7();
        CreateItemSkirtPulseVariant1();
        CreateItemSkirtPulseVariant2();
        CreateItemSkirtPulseVariant3();
        CreateItemSkirtPulseVariant4();
        CreateItemSkirtPulseVariant5();
        CreateItemSkirtPulseVariant6();
        CreateItemSkirtPulseVariant7();
        CreateItemBlouseThreadsVariant1();
        CreateItemBlouseThreadsVariant2();
        CreateItemBlouseThreadsVariant3();
        CreateItemBlouseThreadsVariant4();
        CreateItemBlouseThreadsVariant5();
        CreateItemBlouseThreadsVariant6();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateItemPantsSlimRiftVariant100();
        CreateItemPantsSlimRiftVariant101();
        CreateItemPantsSlimRiftVariant102();
        CreateItemPantsSlimRiftVariant103();
        CreateItemPantsSlimRiftVariant104();
        CreateItemPantsSlimRiftVariant105();
        CreateItemPantsSlimRiftVariant106();
        CreateItemPantsSlimRiftVariant107();
        CreateItemPantsSlimRiftVariant108();
        CreateItemPantsSlimRiftVariant109();
        CreateItemPantsSlimRiftVariant110();
        CreateItemPantsSlimRiftVariant111();
        CreateItemPantsSlimRiftVariant30();
        CreateItemPantsSlimRiftVariant31();
        CreateItemPantsSlimRiftVariant32();
        CreateItemPantsSlimRiftVariant33();
        CreateItemPantsSlimRiftVariant34();
        CreateItemPantsSlimRiftVariant35();
        CreateItemPantsSlimRiftVariant36();
        CreateItemPantsSlimRiftVariant37();
        CreateItemPantsSlimRiftVariant38();
        CreateItemPantsSlimRiftVariant39();
        CreateItemPantsSlimRiftVariant40();
        CreateItemPantsSlimRiftVariant41();
        CreateItemPantsSlimRiftVariant42();
        CreateItemPantsSlimRiftVariant43();
        CreateItemPantsSlimRiftVariant44();
        CreateItemPantsSlimRiftVariant45();
        CreateItemPantsSlimRiftVariant46();
        CreateItemPantsSlimRiftVariant47();
        CreateItemPantsSlimRiftVariant48();
        CreateItemPantsSlimRiftVariant49();
        CreateItemPantsSlimRiftVariant50();
        CreateItemPantsSlimRiftVariant51();
        CreateItemPantsSlimRiftVariant52();
        CreateItemPantsSlimRiftVariant53();
        CreateItemPantsSlimRiftVariant54();
        CreateItemPantsSlimRiftVariant55();
        CreateItemPantsSlimRiftVariant56();
        CreateItemPantsSlimRiftVariant57();
        CreateItemPantsSlimRiftVariant58();
        CreateItemPantsSlimRiftVariant59();
        CreateItemPantsSlimRiftVariant60();
        CreateItemPantsSlimRiftVariant61();
        CreateItemPantsSlimRiftVariant62();
        CreateItemPantsSlimRiftVariant63();
        CreateItemPantsSlimRiftVariant64();
        CreateItemPantsSlimRiftVariant65();
        CreateItemPantsSlimRiftVariant66();
        CreateItemPantsSlimRiftVariant67();
        CreateItemPantsSlimRiftVariant68();
        CreateItemPantsSlimRiftVariant69();
        CreateItemPantsSlimRiftVariant70();
        CreateItemPantsSlimRiftVariant71();
        CreateItemPantsSlimRiftVariant72();
        CreateItemPantsSlimRiftVariant73();
        CreateItemPantsSlimRiftVariant74();
        CreateItemPantsSlimRiftVariant75();
        CreateItemPantsSlimRiftVariant76();
        CreateItemPantsSlimRiftVariant77();
        CreateItemPantsSlimRiftVariant78();
        CreateItemPantsSlimRiftVariant79();
        CreateItemPantsSlimRiftVariant80();
        CreateItemPantsSlimRiftVariant81();
        CreateItemPantsSlimRiftVariant82();
        CreateItemPantsSlimRiftVariant83();
        CreateItemPantsSlimRiftVariant84();
        CreateItemPantsSlimRiftVariant85();
        CreateItemPantsSlimRiftVariant86();
        CreateItemPantsSlimRiftVariant87();
        CreateItemPantsSlimRiftVariant88();
        CreateItemPantsSlimRiftVariant89();
        CreateItemPantsSlimRiftVariant90();
        CreateItemPantsSlimRiftVariant91();
        CreateItemPantsSlimRiftVariant92();
        CreateItemPantsSlimRiftVariant93();
        CreateItemPantsSlimRiftVariant94();
        CreateItemPantsSlimRiftVariant95();
        CreateItemPantsSlimRiftVariant96();
        CreateItemPantsSlimRiftVariant97();
        CreateItemPantsSlimRiftVariant98();
        CreateItemPantsSlimRiftVariant99();
        CreateItemSkirtSapporoCrestVariant100();
        CreateItemSkirtSapporoCrestVariant101();
        CreateItemSkirtSapporoCrestVariant102();
        CreateItemSkirtSapporoCrestVariant103();
        CreateItemSkirtSapporoCrestVariant104();
        CreateItemSkirtSapporoCrestVariant105();
        CreateItemSkirtSapporoCrestVariant106();
        CreateItemSkirtSapporoCrestVariant107();
        CreateItemSkirtSapporoCrestVariant108();
        CreateItemSkirtSapporoCrestVariant109();
        CreateItemSkirtSapporoCrestVariant110();
        CreateItemSkirtSapporoCrestVariant111();
        CreateItemSkirtSapporoCrestVariant112();
        CreateItemSkirtSapporoCrestVariant113();
        CreateItemSkirtSapporoCrestVariant30();
        CreateItemSkirtSapporoCrestVariant32();
        CreateItemSkirtSapporoCrestVariant33();
        CreateItemSkirtSapporoCrestVariant34();
        CreateItemSkirtSapporoCrestVariant35();
        CreateItemSkirtSapporoCrestVariant36();
        CreateItemSkirtSapporoCrestVariant37();
        CreateItemSkirtSapporoCrestVariant38();
        CreateItemSkirtSapporoCrestVariant47();
        CreateItemSkirtSapporoCrestVariant48();
        CreateItemSkirtSapporoCrestVariant52();
        CreateItemSkirtSapporoCrestVariant56();
        CreateItemSkirtSapporoCrestVariant57();
        CreateItemSkirtSapporoCrestVariant60();
        CreateItemSkirtSapporoCrestVariant61();
        CreateItemSkirtSapporoCrestVariant62();
        CreateItemSkirtSapporoCrestVariant69();
        CreateItemSkirtSapporoCrestVariant70();
        CreateItemSkirtSapporoCrestVariant71();
        CreateItemSkirtSapporoCrestVariant72();
        CreateItemSkirtSapporoCrestVariant73();
        CreateItemSkirtSapporoCrestVariant74();
        CreateItemSkirtSapporoCrestVariant75();
        CreateItemSkirtSapporoCrestVariant76();
        CreateItemSkirtSapporoCrestVariant77();
        CreateItemSkirtSapporoCrestVariant78();
        CreateItemSkirtSapporoCrestVariant79();
        CreateItemSkirtSapporoCrestVariant80();
        CreateItemSkirtSapporoCrestVariant81();
        CreateItemSkirtSapporoCrestVariant82();
        CreateItemSkirtSapporoCrestVariant83();
        CreateItemSkirtSapporoCrestVariant84();
        CreateItemSkirtSapporoCrestVariant85();
        CreateItemSkirtSapporoCrestVariant86();
        CreateItemSkirtSapporoCrestVariant87();
        CreateItemSkirtSapporoCrestVariant88();
        CreateItemSkirtSapporoCrestVariant89();
        CreateItemSkirtSapporoCrestVariant90();
        CreateItemSkirtSapporoCrestVariant91();
        CreateItemSkirtSapporoCrestVariant92();
        CreateItemSkirtSapporoCrestVariant93();
        CreateItemSkirtSapporoCrestVariant94();
        CreateItemSkirtSapporoCrestVariant95();
        CreateItemSkirtSapporoCrestVariant96();
        CreateItemSkirtSapporoCrestVariant99();
        CreateItemSkirtPeggNebulaVariant100();
        CreateItemSkirtPeggNebulaVariant101();
        CreateItemSkirtPeggNebulaVariant102();
        CreateItemSkirtPeggNebulaVariant103();
        CreateItemSkirtPeggNebulaVariant104();
        CreateItemSkirtPeggNebulaVariant105();
        CreateItemSkirtPeggNebulaVariant106();
        CreateItemSkirtPeggNebulaVariant107();
        CreateItemSkirtPeggNebulaVariant108();
        CreateItemSkirtPeggNebulaVariant109();
        CreateItemSkirtPeggNebulaVariant110();
        CreateItemSkirtPeggNebulaVariant111();
        CreateItemSkirtPeggNebulaVariant112();
        CreateItemSkirtPeggNebulaVariant113();
        CreateItemSkirtPeggNebulaVariant114();
        CreateItemSkirtPeggNebulaVariant115();
        CreateItemSkirtPeggNebulaVariant116();
        CreateItemSkirtPeggNebulaVariant117();
        CreateItemSkirtPeggNebulaVariant118();
        CreateItemSkirtPeggNebulaVariant119();
        CreateItemSkirtPeggNebulaVariant120();
        CreateItemBlousePeruVerveVariant5();
        CreateItemBlousePeruVerveVariant6();
        CreateItemFlyAndCare40VervoVariant10();
        CreateItemFlyAndCare40VervoVariant11();
        CreateItemFlyAndCare40VervoVariant12();
        CreateItemFlyAndCare40VervoVariant5();
        CreateItemFlyAndCare40VervoVariant6();
        CreateItemFlyAndCare40VervoVariant7();
        CreateItemFlyAndCare40VervoVariant8();
        CreateItemFlyAndCare40VervoVariant9();
        CreateItemCarolinePulseVariant10();
        CreateItemCarolinePulseVariant11();
        CreateItemCarolinePulseVariant12();
        CreateItemCarolinePulseVariant5();
        CreateItemCarolinePulseVariant7();
        CreateItemCarolinePulseVariant8();
        CreateItemCarolinePulseVariant9();
        CreateItemPantQuasarVariant20();
        CreateItemPantQuasarVariant21();
        CreateItemPantQuasarVariant22();
        CreateItemPantQuasarVariant23();
        CreateItemPantQuasarVariant24();
        CreateItemPantQuasarVariant25();
        CreateItemPantQuasarVariant26();
        CreateItemPantQuasarVariant27();
        CreateItemPantQuasarVariant28();
        CreateItemPantQuasarVariant29();
        CreateItemPantQuasarVariant30();
        CreateItemPantQuasarVariant31();
        CreateItemPantQuasarVariant32();
        CreateItemPantQuasarVariant33();
        CreateItemPantQuasarVariant34();
        CreateItemPantQuasarVariant35();
        CreateItemPantQuasarVariant36();
        CreateItemSweatshirtVortexVariant1();
        CreateItemSweatshirtVortexVariant2();
        CreateItemSweatshirtVortexVariant3();
        CreateItemSweatshirtVortexVariant4();
        CreateItemSweatshirtVortexVariant5();
        CreateItemSweatshirtVortexVariant6();
        CreateItemTshirtBasicRaimentVariant1();
        CreateItemTshirtBasicRaimentVariant10();
        CreateItemTshirtBasicRaimentVariant2();
        CreateItemTshirtBasicRaimentVariant3();
        CreateItemTshirtBasicRaimentVariant4();
        CreateItemTshirtBasicRaimentVariant5();
        CreateItemTshirtBasicRaimentVariant6();
        CreateItemTshirtBasicRaimentVariant7();
        CreateItemTshirtBasicRaimentVariant8();
        CreateItemTshirtBasicRaimentVariant9();
        CreateItemTshirtShirtNexusVariant1();
        CreateItemTshirtShirtNexusVariant10();
        CreateItemTshirtShirtNexusVariant2();
        CreateItemTshirtShirtNexusVariant3();
        CreateItemTshirtShirtNexusVariant4();
        CreateItemTshirtShirtNexusVariant5();
        CreateItemTshirtShirtNexusVariant6();
        CreateItemTshirtShirtNexusVariant7();
        CreateItemTshirtShirtNexusVariant8();
        CreateItemTshirtShirtNexusVariant9();
        CreateItemLongtopRhapsodyVariant7();
        CreateItemLongtopRhapsodyVariant8();
        CreateItemVestRadiantVariant13();
        CreateItemVestRadiantVariant14();
        CreateItemVestRadiantVariant15();
        CreateItemVestRadiantVariant16();
        CreateItemVestRadiantVariant17();
        CreateItemVestRadiantVariant18();
        CreateItemVestRadiantVariant19();
        CreateItemVestRadiantVariant20();
        CreateItemVestRadiantVariant21();
        CreateItemVestRadiantVariant22();
        CreateItemVestRadiantVariant23();
        CreateItemVestRadiantVariant24();
        CreateItemVestKopenhagenCrestVariant1();
        CreateItemVestKopenhagenCrestVariant10();
        CreateItemVestKopenhagenCrestVariant11();
        CreateItemVestKopenhagenCrestVariant12();
        CreateItemVestKopenhagenCrestVariant2();
        CreateItemVestKopenhagenCrestVariant3();
        CreateItemVestKopenhagenCrestVariant4();
        CreateItemVestKopenhagenCrestVariant5();
        CreateItemVestKopenhagenCrestVariant6();
        CreateItemVestKopenhagenCrestVariant7();
        CreateItemVestKopenhagenCrestVariant8();
        CreateItemVestKopenhagenCrestVariant9();
        CreateItemJacketNoirVariant9();
        CreateItemCoatTheoDreamVariant1();
        CreateItemCoatTheoDreamVariant2();
        CreateItemCoatTheoDreamVariant3();
        CreateItemCoatTheoDreamVariant4();
        CreateItemCoatKurtDreamVariant1();
        CreateItemCoatKurtDreamVariant2();
        CreateItemCoatKurtDreamVariant3();
        CreateItemCoatKurtDreamVariant4();
        CreateItemHandShoeParisSynergyVariant6();
        CreateItemHandShoeParisSynergyVariant7();
        CreateItemHandShoeParisSynergyVariant8();
        CreateItemHandShoeParisSynergyVariant9();
        CreateItemSlimFitJeansOrlandoOdyseeVariant1();
        CreateItemSlimFitJeansOrlandoOdyseeVariant2();
        CreateItemSlimFitJeansOrlandoOdyseeVariant3();
        CreateItemSlimFitJeansOrlandoOdyseeVariant4();
        CreateItemSlimFitJeansOrlandoOdyseeVariant5();
        CreateItemSlimFitJeansOrlandoOdyseeVariant6();
        CreateItemSlimFitJeansOrlandoOdyseeVariant7();
        CreateItemSlimFitJeansOrlandoOdyseeVariant8();
        CreateItemSkirtRhapsodyVariant10();
        CreateItemSkirtRhapsodyVariant11();
        CreateItemSkirtRhapsodyVariant12();
        CreateItemSkirtRhapsodyVariant13();
        CreateItemSkirtRhapsodyVariant14();
        CreateItemSkirtRhapsodyVariant15();
        CreateItemSkirtRhapsodyVariant16();
        CreateItemSkirtRhapsodyVariant17();
        CreateItemSkirtRhapsodyVariant18();
        CreateItemSkirtRhapsodyVariant19();
        CreateItemSkirtRhapsodyVariant21();
        CreateItemSkirtRhapsodyVariant22();
        CreateItemSkirtRhapsodyVariant23();
        CreateItemSkirtRhapsodyVariant24();
        CreateItemSkirtRhapsodyVariant25();
        CreateItemSkirtRhapsodyVariant26();
        CreateItemSkirtRhapsodyVariant27();
        CreateItemSkirtRhapsodyVariant28();
        CreateItemSkirtRhapsodyVariant37();
        CreateItemSkirtRhapsodyVariant38();
        CreateItemSkirtRhapsodyVariant39();
        CreateItemSkirtRhapsodyVariant40();
        CreateItemSkirtRhapsodyVariant41();
        CreateItemSkirtRhapsodyVariant42();
        CreateItemSkirtRhapsodyVariant43();
        CreateItemSkirtRhapsodyVariant44();
        CreateItemSkirtInstyleVariant1();
        CreateItemSkirtInstyleVariant2();
        CreateItemSkirtInstyleVariant3();
        CreateItemSkirtInstyleVariant4();
        CreateItemSkirtInstyleVariant5();
        CreateItemSkirtInstyleVariant6();
        CreateItemSkirtInstyleVariant7();
        CreateItemSkirtInstyleVariant8();
        CreateItemSkirtEtherealVariant1();
        CreateItemSkirtEtherealVariant10();
        CreateItemSkirtEtherealVariant11();
        CreateItemSkirtEtherealVariant12();
        CreateItemSkirtEtherealVariant13();
        CreateItemSkirtEtherealVariant14();
        CreateItemSkirtEtherealVariant2();
        CreateItemSkirtEtherealVariant3();
        CreateItemSkirtEtherealVariant4();
        CreateItemSkirtEtherealVariant5();
        CreateItemSkirtEtherealVariant6();
        CreateItemSkirtEtherealVariant7();
        CreateItemSkirtEtherealVariant8();
        CreateItemSkirtEtherealVariant9();
        CreateItemPantDreamVariant1();
        CreateItemPantDreamVariant2();
        CreateItemPantDreamVariant3();
        CreateItemPantDreamVariant4();
        CreateItemPantDreamVariant5();
        CreateItemPantDreamVariant6();
        CreateItemPantDreamVariant7();
        CreateItemSkirtCrazeVariant1();
        CreateItemSkirtCrazeVariant2();
        CreateItemSkirtCrazeVariant3();
        CreateItemSkirtCrazeVariant4();
        CreateItemSkirtCrazeVariant5();
        CreateItemSkirtCrazeVariant6();
        CreateItemTshirtShirtRhapsodyVariant1();
        CreateItemTshirtShirtRhapsodyVariant2();
        CreateItemTshirtShirtRhapsodyVariant3();
        CreateItemTshirtShirtRhapsodyVariant4();
        CreateItemTshirtShirtRhapsodyVariant5();
        CreateItemTshirtShirtRhapsodyVariant6();
        CreateItemTShirtDenserPoshVariant1();
        CreateItemTShirtDenserPoshVariant10();
        CreateItemTShirtDenserPoshVariant11();
        CreateItemTShirtDenserPoshVariant12();
        CreateItemTShirtDenserPoshVariant13();
        CreateItemTShirtDenserPoshVariant14();
        CreateItemTShirtDenserPoshVariant15();
        CreateItemTShirtDenserPoshVariant16();
        CreateItemTShirtDenserPoshVariant17();
        CreateItemTShirtDenserPoshVariant18();
        CreateItemTShirtDenserPoshVariant2();
        CreateItemTShirtDenserPoshVariant3();
        CreateItemTShirtDenserPoshVariant4();
        CreateItemTShirtDenserPoshVariant5();
        CreateItemTShirtDenserPoshVariant6();
        CreateItemTShirtDenserPoshVariant7();
        CreateItemTShirtDenserPoshVariant8();
        CreateItemTShirtDenserPoshVariant9();
        CreateItemDressWithoutSleevesObsidianVariant7();
        CreateItemDressWithoutSleevesObsidianVariant8();
        CreateItemDressWithoutSleevesObsidianVariant9();
        CreateItemBagRhapsodyVariant21();
        CreateItemShirtElvioZephyrVariant10();
        CreateItemShirtElvioZephyrVariant11();
        CreateItemShirtElvioZephyrVariant12();
        CreateItemShirtElvioZephyrVariant13();
        CreateItemShirtElvioZephyrVariant14();
        CreateItemVestOutdoorVariant10();
        CreateItemVestOutdoorVariant11();
        CreateItemVestOutdoorVariant12();
        CreateItemElegantStripedSuitRiftVariant1();
        CreateItemElegantStripedSuitRiftVariant2();
        CreateItemElegantStripedSuitRiftVariant3();
        CreateItemElegantStripedSuitRiftVariant4();
        CreateItemElegantStripedSuitRiftVariant5();
        CreateItemElegantStripedSuitRiftVariant6();
        CreateItemElegantStripedSuitRiftVariant7();
        CreateItemClassicSuitRiftVariant1();
        CreateItemClassicSuitRiftVariant10();
        CreateItemClassicSuitRiftVariant11();
        CreateItemClassicSuitRiftVariant12();
        CreateItemClassicSuitRiftVariant13();
        CreateItemClassicSuitRiftVariant14();
        CreateItemClassicSuitRiftVariant15();
        CreateItemClassicSuitRiftVariant16();
        CreateItemClassicSuitRiftVariant2();
        CreateItemClassicSuitRiftVariant3();
        CreateItemClassicSuitRiftVariant4();
        CreateItemClassicSuitRiftVariant5();
        CreateItemClassicSuitRiftVariant6();
        CreateItemClassicSuitRiftVariant7();
        CreateItemClassicSuitRiftVariant8();
        CreateItemClassicSuitRiftVariant9();
        CreateItemMensSuitEtherealVariant1();
        CreateItemMensSuitEtherealVariant10();
        CreateItemMensSuitEtherealVariant2();
        CreateItemMensSuitEtherealVariant3();
        CreateItemMensSuitEtherealVariant4();
        CreateItemMensSuitEtherealVariant5();
        CreateItemMensSuitEtherealVariant6();
        CreateItemMensSuitEtherealVariant7();
        CreateItemMensSuitEtherealVariant8();
        CreateItemMensSuitEtherealVariant9();
        CreateItemTShirtJiveNebulaVariant1();
        CreateItemTShirtJiveNebulaVariant10();
        CreateItemTShirtJiveNebulaVariant11();
        CreateItemTShirtJiveNebulaVariant12();
        CreateItemTShirtJiveNebulaVariant13();
        CreateItemTShirtJiveNebulaVariant14();
        CreateItemTShirtJiveNebulaVariant15();
        CreateItemTShirtJiveNebulaVariant16();
        CreateItemTShirtJiveNebulaVariant17();
        CreateItemTShirtJiveNebulaVariant18();
        CreateItemTShirtJiveNebulaVariant2();
        CreateItemTShirtJiveNebulaVariant3();
        CreateItemTShirtJiveNebulaVariant4();
        CreateItemTShirtJiveNebulaVariant5();
        CreateItemTShirtJiveNebulaVariant6();
        CreateItemTShirtJiveNebulaVariant7();
        CreateItemTShirtJiveNebulaVariant8();
        CreateItemTShirtJiveNebulaVariant9();
        CreateItemShirtDrapesVariant1();
        CreateItemShirtDrapesVariant10();
        CreateItemShirtDrapesVariant11();
        CreateItemShirtDrapesVariant2();
        CreateItemShirtDrapesVariant3();
        CreateItemShirtDrapesVariant4();
        CreateItemShirtDrapesVariant5();
        CreateItemShirtDrapesVariant6();
        CreateItemShirtDrapesVariant7();
        CreateItemShirtDrapesVariant8();
        CreateItemShirtDrapesVariant9();
        CreateItemHikingBootsWsCrimsonVariant1();
        CreateItemHikingBootsWsCrimsonVariant10();
        CreateItemHikingBootsWsCrimsonVariant11();
        CreateItemHikingBootsWsCrimsonVariant12();
        CreateItemHikingBootsWsCrimsonVariant2();
        CreateItemHikingBootsWsCrimsonVariant3();
        CreateItemHikingBootsWsCrimsonVariant4();
        CreateItemHikingBootsWsCrimsonVariant5();
        CreateItemHikingBootsWsCrimsonVariant6();
        CreateItemHikingBootsWsCrimsonVariant7();
        CreateItemHikingBootsWsCrimsonVariant8();
        CreateItemHikingBootsWsCrimsonVariant9();
        CreateItemHikingBootCrimsonVariant1();
        CreateItemHikingBootCrimsonVariant10();
        CreateItemHikingBootCrimsonVariant11();
        CreateItemHikingBootCrimsonVariant12();
        CreateItemHikingBootCrimsonVariant13();
        CreateItemHikingBootCrimsonVariant14();
        CreateItemHikingBootCrimsonVariant15();
        CreateItemHikingBootCrimsonVariant16();
        CreateItemHikingBootCrimsonVariant17();
        CreateItemHikingBootCrimsonVariant18();
        CreateItemHikingBootCrimsonVariant19();
        CreateItemHikingBootCrimsonVariant2();
        CreateItemHikingBootCrimsonVariant20();
        CreateItemHikingBootCrimsonVariant21();
        CreateItemHikingBootCrimsonVariant22();
        CreateItemHikingBootCrimsonVariant23();
        CreateItemHikingBootCrimsonVariant24();
        CreateItemHikingBootCrimsonVariant25();
        CreateItemHikingBootCrimsonVariant26();
        CreateItemHikingBootCrimsonVariant27();
        CreateItemHikingBootCrimsonVariant28();
        CreateItemHikingBootCrimsonVariant29();
        CreateItemHikingBootCrimsonVariant3();
        CreateItemHikingBootCrimsonVariant30();
        CreateItemHikingBootCrimsonVariant31();
        CreateItemHikingBootCrimsonVariant32();
        CreateItemHikingBootCrimsonVariant33();
        CreateItemHikingBootCrimsonVariant34();
        CreateItemHikingBootCrimsonVariant35();
        CreateItemHikingBootCrimsonVariant36();
        CreateItemHikingBootCrimsonVariant37();
        CreateItemHikingBootCrimsonVariant38();
        CreateItemHikingBootCrimsonVariant39();
        CreateItemHikingBootCrimsonVariant4();
        CreateItemHikingBootCrimsonVariant5();
        CreateItemHikingBootCrimsonVariant6();
        CreateItemHikingBootCrimsonVariant7();
        CreateItemHikingBootCrimsonVariant8();
        CreateItemHikingBootCrimsonVariant9();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant1();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant10();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant11();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant12();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant13();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant14();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant15();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant16();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant17();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant18();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant19();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant2();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant20();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant21();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant22();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant3();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant4();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant5();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant6();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant7();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant8();
        CreateItemAllTerrainMerinoIndex4CrimsonVariant9();
        CreateItemCertifiedFleeceStyleVariant1();
        CreateItemCertifiedFleeceStyleVariant10();
        CreateItemCertifiedFleeceStyleVariant11();
        CreateItemCertifiedFleeceStyleVariant12();
        CreateItemCertifiedFleeceStyleVariant13();
        CreateItemCertifiedFleeceStyleVariant14();
        CreateItemCertifiedFleeceStyleVariant15();
        CreateItemCertifiedFleeceStyleVariant16();
        CreateItemCertifiedFleeceStyleVariant2();
        CreateItemCertifiedFleeceStyleVariant3();
        CreateItemCertifiedFleeceStyleVariant4();
        CreateItemCertifiedFleeceStyleVariant5();
        CreateItemCertifiedFleeceStyleVariant6();
        CreateItemCertifiedFleeceStyleVariant7();
        CreateItemCertifiedFleeceStyleVariant8();
        CreateItemCertifiedFleeceStyleVariant9();
        CreateItemNitroTeamEnchantVariant1();
        CreateItemNitroTeamEnchantVariant2();
        CreateItemNitroTeamEnchantVariant3();
        CreateItemNitroTeamEnchantVariant4();
        CreateItemNitroTeamEnchantVariant5();
        CreateItemNitroTeamEnchantVariant6();
        CreateItemJoggingSuitXFitRhapsodyVariant1();
        CreateItemJoggingSuitXFitRhapsodyVariant10();
        CreateItemJoggingSuitXFitRhapsodyVariant11();
        CreateItemJoggingSuitXFitRhapsodyVariant12();
        CreateItemJoggingSuitXFitRhapsodyVariant13();
        CreateItemJoggingSuitXFitRhapsodyVariant14();
        CreateItemJoggingSuitXFitRhapsodyVariant2();
        CreateItemJoggingSuitXFitRhapsodyVariant3();
        CreateItemJoggingSuitXFitRhapsodyVariant4();
        CreateItemJoggingSuitXFitRhapsodyVariant5();
        CreateItemJoggingSuitXFitRhapsodyVariant6();
        CreateItemJoggingSuitXFitRhapsodyVariant7();
        CreateItemJoggingSuitXFitRhapsodyVariant8();
        CreateItemJoggingSuitXFitRhapsodyVariant9();
        CreateItemSkirtCraze3Variant1();
        CreateItemSkirtCraze3Variant2();
        CreateItemSkirtCraze3Variant3();
        CreateItemSkirtCraze3Variant4();
        CreateItemSkirtCraze3Variant5();
        CreateItemOuterFabricD51963CrestVariant1();
        CreateItemOuterFabricD51963CrestVariant2();
        CreateItemPremiumYarn30CrestVariant1();
        CreateItemPremiumYarn30CrestVariant2();
        CreateItemPremiumYarn30CrestVariant3();
        CreateItemPremiumYarn30CrestVariant4();
        CreateItemPremiumYarn50CrestVariant1();
        CreateItemPremiumYarn50CrestVariant2();
        CreateItemPremiumYarn50CrestVariant3();
        CreateItemPremiumYarn50CrestVariant4();
        CreateItemPremiumYarn50CrestVariant5();
        CreateItemPremiumYarn75CrestVariant1();
        CreateItemPremiumYarn75CrestVariant2();
        CreateItemPremiumYarn75CrestVariant3();
        CreateItemPremiumYarn75CrestVariant4();
        CreateItemPremiumYarn75CrestVariant5();
        CreateItemZipperBandElasticVariant1();
        CreateItemZipperBandElasticVariant10();
        CreateItemZipperBandElasticVariant11();
        CreateItemZipperBandElasticVariant12();
        CreateItemZipperBandElasticVariant13();
        CreateItemZipperBandElasticVariant14();
        CreateItemZipperBandElasticVariant15();
        CreateItemZipperBandElasticVariant16();
        CreateItemZipperBandElasticVariant17();
        CreateItemZipperBandElasticVariant18();
        CreateItemZipperBandElasticVariant2();
        CreateItemZipperBandElasticVariant3();
        CreateItemZipperBandElasticVariant4();
        CreateItemZipperBandElasticVariant5();
        CreateItemZipperBandElasticVariant6();
        CreateItemZipperBandElasticVariant7();
        CreateItemZipperBandElasticVariant8();
        CreateItemZipperBandElasticVariant9();
        CreateItemSizelabelDetailVariant1();
        CreateItemCareLabelVariant1();
        CreateItemHangtagVariant1();
        CreateItemZipperCrestVariant1();
        CreateItemZipperCrestVariant10();
        CreateItemZipperCrestVariant11();
        CreateItemZipperCrestVariant12();
        CreateItemZipperCrestVariant13();
        CreateItemZipperCrestVariant14();
        CreateItemZipperCrestVariant2();
        CreateItemZipperCrestVariant3();
        CreateItemZipperCrestVariant4();
        CreateItemZipperCrestVariant5();
        CreateItemZipperCrestVariant6();
        CreateItemZipperCrestVariant7();
        CreateItemZipperCrestVariant8();
        CreateItemZipperCrestVariant9();
        CreateItemCupBraPetalVariant1();
        CreateItemCupBraPetalVariant10();
        CreateItemCupBraPetalVariant100();
        CreateItemCupBraPetalVariant101();
        CreateItemCupBraPetalVariant102();
        CreateItemCupBraPetalVariant103();
        CreateItemCupBraPetalVariant104();
        CreateItemCupBraPetalVariant105();
        CreateItemCupBraPetalVariant106();
        CreateItemCupBraPetalVariant107();
        CreateItemCupBraPetalVariant108();
        CreateItemCupBraPetalVariant109();
        CreateItemCupBraPetalVariant11();
        CreateItemCupBraPetalVariant110();
        CreateItemCupBraPetalVariant111();
        CreateItemCupBraPetalVariant112();
        CreateItemCupBraPetalVariant113();
        CreateItemCupBraPetalVariant114();
        CreateItemCupBraPetalVariant115();
        CreateItemCupBraPetalVariant116();
        CreateItemCupBraPetalVariant117();
        CreateItemCupBraPetalVariant118();
        CreateItemCupBraPetalVariant119();
        CreateItemCupBraPetalVariant12();
        CreateItemCupBraPetalVariant120();
        CreateItemCupBraPetalVariant121();
        CreateItemCupBraPetalVariant122();
        CreateItemCupBraPetalVariant123();
        CreateItemCupBraPetalVariant124();
        CreateItemCupBraPetalVariant125();
        CreateItemCupBraPetalVariant126();
        CreateItemCupBraPetalVariant127();
        CreateItemCupBraPetalVariant128();
        CreateItemCupBraPetalVariant13();
        CreateItemCupBraPetalVariant14();
        CreateItemCupBraPetalVariant15();
        CreateItemCupBraPetalVariant16();
        CreateItemCupBraPetalVariant17();
        CreateItemCupBraPetalVariant18();
        CreateItemCupBraPetalVariant19();
        CreateItemCupBraPetalVariant2();
        CreateItemCupBraPetalVariant20();
        CreateItemCupBraPetalVariant21();
        CreateItemCupBraPetalVariant22();
        CreateItemCupBraPetalVariant23();
        CreateItemCupBraPetalVariant24();
        CreateItemCupBraPetalVariant25();
        CreateItemCupBraPetalVariant26();
        CreateItemCupBraPetalVariant27();
        CreateItemCupBraPetalVariant28();
        CreateItemCupBraPetalVariant29();
        CreateItemCupBraPetalVariant3();
        CreateItemCupBraPetalVariant30();
        CreateItemCupBraPetalVariant31();
        CreateItemCupBraPetalVariant32();
        CreateItemCupBraPetalVariant33();
        CreateItemCupBraPetalVariant34();
        CreateItemCupBraPetalVariant35();
        CreateItemCupBraPetalVariant36();
        CreateItemCupBraPetalVariant37();
        CreateItemCupBraPetalVariant38();
        CreateItemCupBraPetalVariant39();
        CreateItemCupBraPetalVariant4();
        CreateItemCupBraPetalVariant40();
        CreateItemCupBraPetalVariant41();
        CreateItemCupBraPetalVariant42();
        CreateItemCupBraPetalVariant43();
        CreateItemCupBraPetalVariant44();
        CreateItemCupBraPetalVariant45();
        CreateItemCupBraPetalVariant46();
        CreateItemCupBraPetalVariant47();
        CreateItemCupBraPetalVariant48();
        CreateItemCupBraPetalVariant49();
        CreateItemCupBraPetalVariant5();
        CreateItemCupBraPetalVariant50();
        CreateItemCupBraPetalVariant51();
        CreateItemCupBraPetalVariant52();
        CreateItemCupBraPetalVariant53();
        CreateItemCupBraPetalVariant54();
        CreateItemCupBraPetalVariant55();
        CreateItemCupBraPetalVariant56();
        CreateItemCupBraPetalVariant57();
        CreateItemCupBraPetalVariant58();
        CreateItemCupBraPetalVariant59();
        CreateItemCupBraPetalVariant6();
        CreateItemCupBraPetalVariant60();
        CreateItemCupBraPetalVariant61();
        CreateItemCupBraPetalVariant62();
        CreateItemCupBraPetalVariant63();
        CreateItemCupBraPetalVariant64();
        CreateItemCupBraPetalVariant65();
        CreateItemCupBraPetalVariant66();
        CreateItemCupBraPetalVariant67();
        CreateItemCupBraPetalVariant68();
        CreateItemCupBraPetalVariant69();
        CreateItemCupBraPetalVariant7();
        CreateItemCupBraPetalVariant70();
        CreateItemCupBraPetalVariant71();
        CreateItemCupBraPetalVariant72();
        CreateItemCupBraPetalVariant73();
        CreateItemCupBraPetalVariant74();
        CreateItemCupBraPetalVariant75();
        CreateItemCupBraPetalVariant76();
        CreateItemCupBraPetalVariant77();
        CreateItemCupBraPetalVariant78();
        CreateItemCupBraPetalVariant79();
        CreateItemCupBraPetalVariant8();
        CreateItemCupBraPetalVariant80();
        CreateItemCupBraPetalVariant81();
        CreateItemCupBraPetalVariant82();
        CreateItemCupBraPetalVariant83();
        CreateItemCupBraPetalVariant84();
        CreateItemCupBraPetalVariant85();
        CreateItemCupBraPetalVariant86();
        CreateItemCupBraPetalVariant87();
        CreateItemCupBraPetalVariant88();
        CreateItemCupBraPetalVariant89();
        CreateItemCupBraPetalVariant9();
        CreateItemCupBraPetalVariant90();
        CreateItemCupBraPetalVariant91();
        CreateItemCupBraPetalVariant92();
        CreateItemCupBraPetalVariant93();
        CreateItemCupBraPetalVariant94();
        CreateItemCupBraPetalVariant95();
        CreateItemCupBraPetalVariant96();
        CreateItemCupBraPetalVariant97();
        CreateItemCupBraPetalVariant98();
        CreateItemCupBraPetalVariant99();
        CreateItemFrehUpVervoVariant1();
        CreateItemFrehUpVervoVariant2();
        CreateItemFrehUpVervoVariant3();
        CreateItemFrehUpVervoVariant4();
        CreateItemFrehUpVervoVariant5();
        CreateItemFrehUpVervoVariant6();
        CreateItemFrehUpVervoVariant7();
        CreateItemFrehUpVervoVariant8();
        CreateItemFrehUpVervoVariant9();
        CreateItemSatinLook20VervoVariant1();
        CreateItemSatinLook20VervoVariant10();
        CreateItemSatinLook20VervoVariant11();
        CreateItemSatinLook20VervoVariant12();
        CreateItemSatinLook20VervoVariant13();
        CreateItemSatinLook20VervoVariant14();
        CreateItemSatinLook20VervoVariant15();
        CreateItemSatinLook20VervoVariant16();
        CreateItemSatinLook20VervoVariant17();
        CreateItemSatinLook20VervoVariant18();
        CreateItemSatinLook20VervoVariant19();
        CreateItemSatinLook20VervoVariant2();
        CreateItemSatinLook20VervoVariant20();
        CreateItemSatinLook20VervoVariant21();
        CreateItemSatinLook20VervoVariant22();
        CreateItemSatinLook20VervoVariant23();
        CreateItemSatinLook20VervoVariant24();
        CreateItemSatinLook20VervoVariant25();
        CreateItemSatinLook20VervoVariant26();
        CreateItemSatinLook20VervoVariant27();
        CreateItemSatinLook20VervoVariant28();
        CreateItemSatinLook20VervoVariant29();
        CreateItemSatinLook20VervoVariant3();
        CreateItemSatinLook20VervoVariant30();
        CreateItemSatinLook20VervoVariant31();
        CreateItemSatinLook20VervoVariant32();
        CreateItemSatinLook20VervoVariant33();
        CreateItemSatinLook20VervoVariant34();
        CreateItemSatinLook20VervoVariant35();
        CreateItemSatinLook20VervoVariant36();
        CreateItemSatinLook20VervoVariant37();
        CreateItemSatinLook20VervoVariant38();
        CreateItemSatinLook20VervoVariant39();
        CreateItemSatinLook20VervoVariant4();
        CreateItemSatinLook20VervoVariant40();
        CreateItemSatinLook20VervoVariant41();
        CreateItemSatinLook20VervoVariant42();
        CreateItemSatinLook20VervoVariant43();
        CreateItemSatinLook20VervoVariant44();
        CreateItemSatinLook20VervoVariant45();
        CreateItemSatinLook20VervoVariant46();
        CreateItemSatinLook20VervoVariant47();
        CreateItemSatinLook20VervoVariant48();
        CreateItemSatinLook20VervoVariant49();
        CreateItemSatinLook20VervoVariant5();
        CreateItemSatinLook20VervoVariant50();
        CreateItemSatinLook20VervoVariant51();
        CreateItemSatinLook20VervoVariant52();
        CreateItemSatinLook20VervoVariant53();
        CreateItemSatinLook20VervoVariant54();
        CreateItemSatinLook20VervoVariant55();
        CreateItemSatinLook20VervoVariant56();
        CreateItemSatinLook20VervoVariant57();
        CreateItemSatinLook20VervoVariant58();
        CreateItemSatinLook20VervoVariant59();
        CreateItemSatinLook20VervoVariant6();
        CreateItemSatinLook20VervoVariant60();
        CreateItemSatinLook20VervoVariant61();
        CreateItemSatinLook20VervoVariant62();
        CreateItemSatinLook20VervoVariant63();
        CreateItemSatinLook20VervoVariant64();
        CreateItemSatinLook20VervoVariant65();
        CreateItemSatinLook20VervoVariant66();
        CreateItemSatinLook20VervoVariant67();
        CreateItemSatinLook20VervoVariant68();
        CreateItemSatinLook20VervoVariant69();
        CreateItemSatinLook20VervoVariant7();
        CreateItemSatinLook20VervoVariant70();
        CreateItemSatinLook20VervoVariant8();
        CreateItemSatinLook20VervoVariant9();
        CreateItemFlyAndCare40VervoVariant1();
        CreateItemFlyAndCare40VervoVariant2();
        CreateItemFlyAndCare40VervoVariant3();
        CreateItemFlyAndCare40VervoVariant4();
        CreateItemCountryClubVervoVariant11();
        CreateItemCountryClubVervoVariant12();
        CreateItemCountryClubVervoVariant14();
        CreateItemCountryClubVervoVariant15();
        CreateItemCountryClubVervoVariant17();
        CreateItemCountryClubVervoVariant18();
        CreateItemCountryClubVervoVariant2();
        CreateItemCountryClubVervoVariant20();
        CreateItemCountryClubVervoVariant21();
        CreateItemCountryClubVervoVariant23();
        CreateItemCountryClubVervoVariant24();
        CreateItemCountryClubVervoVariant3();
        CreateItemCountryClubVervoVariant5();
        CreateItemCountryClubVervoVariant6();
        CreateItemCountryClubVervoVariant8();
        CreateItemCountryClubVervoVariant9();
        CreateItemFinestCottonMerinoWoolVervoVariant1();
        CreateItemFinestCottonMerinoWoolVervoVariant2();
        CreateItemFinestCottonMerinoWoolVervoVariant3();
        CreateItemFinestCottonMerinoWoolVervoVariant4();
        CreateItemFinestCottonMerinoWoolVervoVariant5();
        CreateItemFinestCottonMerinoWoolVervoVariant6();
        CreateItemShirtMytikas2Variant1();
        CreateItemShirtMytikas2Variant2();
        CreateItemShirtMytikas2Variant3();
        CreateItemShirtMytikas2Variant4();
        CreateItemShirtMytikas2Variant5();
        CreateItemShirtMytikas2Variant6();
        CreateItemShirtMytikas2Variant7();
        CreateItemPulloverDrapesVariant1();
        CreateItemPulloverDrapesVariant2();
        CreateItemPulloverDrapesVariant3();
        CreateItemPulloverDrapesVariant4();
        CreateItemPulloverDrapesVariant5();
        CreateItemPantsWinterDrapesVariant1();
        CreateItemPantsWinterDrapesVariant2();
        CreateItemPantsWinterDrapesVariant3();
        CreateItemPantsWinterDrapesVariant4();
        CreateItemPantsWinterDrapesVariant5();
        CreateItemPantsWinterDrapesVariant6();
    end;

    // Item: 0015018
    procedure CreateItemPantsSlimRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGray(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant100(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode100Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize28(), 29, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 100);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant101(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode101Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize29(), 30, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 101);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant102(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode102Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize30(), 30, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 102);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant103(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode103Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize31(), 31, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 103);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant104(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode104Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize32(), 32, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 104);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant105(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode105Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize33(), 33, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 105);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant106(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode106Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize34(), 34, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 106);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant107(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode107Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize35(), 35, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 107);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant108(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode108Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize36(), 36, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 108);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant109(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode109Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize37(), 37, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 109);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGray(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant110(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode110Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize38(), 38, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 110);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant111(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode111Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize39(), 39, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 111);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant112(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode112Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize40(), 40, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 112);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGray(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGray(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGray(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGray(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourGray(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize17(), 10, ColourModule.CreateColourRed(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize18(), 20, ColourModule.CreateColourRed(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize19(), 30, ColourModule.CreateColourRed(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize20(), 40, ColourModule.CreateColourRed(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize21(), 50, ColourModule.CreateColourRed(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize22(), 60, ColourModule.CreateColourRed(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize23(), 70, ColourModule.CreateColourRed(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize24(), 80, ColourModule.CreateColourRed(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize17(), 10, ColourModule.CreateColourGray(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize18(), 20, ColourModule.CreateColourGray(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize19(), 30, ColourModule.CreateColourGray(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize20(), 40, ColourModule.CreateColourGray(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize21(), 50, ColourModule.CreateColourGray(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize22(), 60, ColourModule.CreateColourGray(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize23(), 70, ColourModule.CreateColourGray(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize24(), 80, ColourModule.CreateColourGray(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize1(), 2, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize1(), 2, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize2(), 3, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize3(), 4, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize4(), 5, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize5(), 6, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize6(), 7, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize7(), 8, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize8(), 9, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize9(), 10, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize10(), 11, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize11(), 12, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 44);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant45(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode45Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize12(), 13, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 45);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant46(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode46Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize13(), 14, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 46);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize14(), 15, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize15(), 16, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant49(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode49Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize16(), 17, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 49);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant50(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode50Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize17(), 18, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 50);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant51(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode51Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize18(), 19, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 51);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize19(), 20, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant53(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode53Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize20(), 21, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 53);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant54(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode54Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize21(), 22, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 54);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant55(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode55Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize22(), 23, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 55);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant56(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode56Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize23(), 24, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 56);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant57(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode57Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize24(), 25, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 57);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant58(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode58Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize25(), 26, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 58);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant59(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode59Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize26(), 27, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 59);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant60(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode60Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize27(), 28, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 60);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant61(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode61Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize28(), 29, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 61);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant62(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode62Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize29(), 30, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 62);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant63(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode63Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize30(), 30, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 63);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant64(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode64Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize31(), 31, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 64);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant65(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode65Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize32(), 32, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 65);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant66(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode66Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize33(), 33, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 66);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant67(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode67Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize34(), 34, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 67);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant68(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode68Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize35(), 35, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 68);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant69(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode69Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize36(), 36, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 69);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant70(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode70Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize37(), 37, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 70);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant71(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode71Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize38(), 38, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 71);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant72(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode72Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize39(), 39, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 72);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant73(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode73Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize40(), 40, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 73);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant74(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode74Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize23(), 24, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 74);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant75(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode75Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize2(), 3, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 75);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant76(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode76Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize3(), 4, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 76);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant77(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode77Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize4(), 5, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 77);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant78(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode78Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize5(), 6, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 78);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant79(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode79Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize6(), 7, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 79);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant80(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode80Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize7(), 8, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 80);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant81(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode81Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize8(), 9, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 81);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant82(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode82Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize9(), 10, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 82);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant83(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode83Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize10(), 11, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 83);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant84(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode84Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize11(), 12, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 84);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant85(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode85Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize12(), 13, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 85);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant86(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode86Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize13(), 14, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 86);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant87(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode87Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize14(), 15, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 87);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant88(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode88Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize15(), 16, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 88);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant89(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode89Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize16(), 17, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 89);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemPantsSlimRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGray(), '', 9);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant90(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode90Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize17(), 18, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 90);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant91(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode91Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize18(), 19, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 91);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant92(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode92Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize19(), 20, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 92);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant93(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode93Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize20(), 21, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 93);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant94(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode94Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize21(), 22, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 94);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant95(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode95Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize22(), 23, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 95);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant96(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode96Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize24(), 25, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 96);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant97(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode97Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize25(), 26, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 97);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant98(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode98Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize26(), 27, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 98);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsSlimRiftVariant99(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode99Tok(), ItemModule.CreateItemPantsSlimRift(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize27(), 28, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 99);

        exit(ItemVariantGlobal);
    end;

    // Item: 0015019
    procedure CreateItemPantPerfectSlimQuasarVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGray(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGray(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGray(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGray(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGray(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGray(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantPerfectSlimQuasarVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPantPerfectSlimQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 0051644
    procedure CreateItemJeggingsSlimFitEnigmaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemJeggingsSlimFitEnigma(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1010053
    procedure CreateItemSkirtSapporoCrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant100(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode100Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPink(), '', 100);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant101(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode101Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourPink(), '', 101);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant102(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode102Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 102);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant103(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode103Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 103);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant104(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode104Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 104);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant105(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode105Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 105);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant106(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode106Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 106);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant107(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode107Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 107);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant108(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode108Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 108);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant109(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode109Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 109);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant110(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode110Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourSkyBlue(), '', 110);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant111(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode111Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourSkyBlue(), '', 111);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant112(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode112Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 112);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant113(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode113Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 113);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPink(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPink(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPink(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlackStoned(), ColourModule.CreateStatisticColourBlue(), 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant56(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode56Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 56);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant57(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode57Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 57);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant60(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode60Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourYellow(), '', 60);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant61(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode61Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourYellow(), '', 61);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant62(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode62Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourYellow(), '', 62);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant69(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode69Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourLightGreen(), '', 69);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant70(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode70Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlue(), '', 70);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant71(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode71Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlue(), '', 71);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant72(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode72Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlue(), '', 72);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant73(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode73Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlue(), '', 73);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant74(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode74Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSkyBlue(), '', 74);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant75(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode75Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourSkyBlue(), '', 75);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant76(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode76Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourSkyBlue(), '', 76);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant77(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode77Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourSkyBlue(), '', 77);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant78(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode78Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourSkyBlue(), '', 78);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant79(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode79Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourWhite(), '', 79);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant80(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode80Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourWhite(), '', 80);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant81(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode81Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourWhite(), '', 81);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant82(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode82Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourWhite(), '', 82);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant83(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode83Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourYellow(), '', 83);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant84(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode84Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPeaGreen(), '', 84);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant85(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode85Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourSkyBlue(), '', 85);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant86(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode86Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPeaGreen(), '', 86);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant87(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode87Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPeaGreen(), '', 87);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant88(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode88Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 88);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant89(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode89Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 89);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 9);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant90(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode90Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 90);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant91(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode91Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 91);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant92(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode92Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 92);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant93(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode93Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 93);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant94(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode94Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 94);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant95(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode95Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 95);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant96(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode96Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 96);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtSapporoCrestVariant99(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode99Tok(), ItemModule.CreateItemSkirtSapporoCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPink(), '', 99);

        exit(ItemVariantGlobal);
    end;

    // Item: 1010061
    procedure CreateItemSkirtAlinaMirageVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlue(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlue(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlue(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBlue(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize1(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize2(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize3(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize4(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize5(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize6(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize7(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize8(), 9, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize9(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize10(), 11, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize11(), 12, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize12(), 13, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize13(), 14, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize14(), 15, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize15(), 16, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize16(), 17, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize17(), 18, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize18(), 19, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize19(), 20, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize20(), 21, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize21(), 22, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize22(), 23, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize23(), 24, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize24(), 25, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize25(), 26, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize26(), 27, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize27(), 28, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize28(), 29, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize31(), 31, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 44);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant45(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode45Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize32(), 32, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 45);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant46(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode46Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize33(), 33, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 46);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize34(), 34, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize35(), 35, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant49(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode49Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize36(), 36, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 49);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant50(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode50Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize37(), 37, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 50);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant51(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode51Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize38(), 38, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 51);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize39(), 39, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant53(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode53Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize40(), 40, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 53);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant54(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode54Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize29(), 30, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 54);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant55(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode55Tok(), ItemModule.CreateItemSkirtAlinaMirage(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize30(), 30, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 55);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtAlinaMirageVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkirtAlinaMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1010067
    procedure CreateItemSkirtPeggNebulaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant100(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode100Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPink(), '', 100);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant101(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode101Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPink(), '', 101);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant102(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode102Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPink(), '', 102);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant103(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode103Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourPink(), '', 103);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant104(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode104Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourPink(), '', 104);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant105(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode105Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourPink(), '', 105);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant106(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode106Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourPink(), '', 106);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant107(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode107Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourPink(), '', 107);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant108(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode108Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourPink(), '', 108);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant109(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode109Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourPink(), '', 109);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant110(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode110Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourSilver(), '', 110);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant111(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode111Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourSilver(), '', 111);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant112(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode112Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSilver(), '', 112);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant113(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode113Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourSilver(), '', 113);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant114(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode114Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourSilver(), '', 114);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant115(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode115Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourSilver(), '', 115);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant116(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode116Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourSilver(), '', 116);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant117(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode117Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourSilver(), '', 117);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant118(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode118Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourSilver(), '', 118);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant119(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode119Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourSilver(), '', 119);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant120(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode120Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourSilver(), '', 120);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPeaGreen(), ColourModule.CreateStatisticColourGreen(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPeaGreen(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourYellow(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPeaGreen(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPeaGreen(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRed(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWhite(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourWhite(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourWhite(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourWhite(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourWhite(), '', 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourYellow(), '', 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourYellow(), '', 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourYellow(), '', 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourYellow(), '', 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), '', 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), '', 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), '', 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), '', 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), '', 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), '', 44);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant45(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode45Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), '', 45);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant46(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode46Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), '', 46);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourBeige(), '', 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourBeige(), '', 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant49(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode49Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourBeige(), '', 49);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant50(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode50Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPeaGreen(), '', 50);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant51(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode51Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourPeaGreen(), '', 51);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourPeaGreen(), '', 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant53(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode53Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourPeaGreen(), '', 53);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant54(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode54Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourPeaGreen(), '', 54);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant55(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode55Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourPeaGreen(), '', 55);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant56(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode56Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourPeaGreen(), '', 56);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant57(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode57Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourPeaGreen(), '', 57);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant58(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode58Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGreen(), '', 58);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant59(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode59Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGreen(), '', 59);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant60(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode60Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGreen(), '', 60);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant61(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode61Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGreen(), '', 61);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant62(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode62Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGreen(), '', 62);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant63(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode63Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGreen(), '', 63);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant64(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode64Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourGreen(), '', 64);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant65(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode65Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourGreen(), '', 65);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant66(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode66Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourGreen(), '', 66);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant67(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode67Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourGreen(), '', 67);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant68(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode68Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourGreen(), '', 68);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant69(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode69Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRed(), '', 69);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant70(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode70Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRed(), '', 70);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant71(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode71Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRed(), '', 71);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant72(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode72Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRed(), '', 72);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant73(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode73Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourRed(), '', 73);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant74(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode74Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourRed(), '', 74);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant75(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode75Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourRed(), '', 75);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant76(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode76Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourRed(), '', 76);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant77(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode77Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourRed(), '', 77);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant78(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode78Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourRed(), '', 78);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant79(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode79Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourRed(), '', 79);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant80(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode80Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourCocoa(), '', 80);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant81(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode81Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourCocoa(), '', 81);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant82(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode82Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourCocoa(), '', 82);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant83(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode83Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourCocoa(), '', 83);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant84(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode84Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourCocoa(), '', 84);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant85(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode85Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourCocoa(), '', 85);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant86(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode86Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourCocoa(), '', 86);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant87(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode87Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourCocoa(), '', 87);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant88(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode88Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourCocoa(), '', 88);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant89(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode89Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourCocoa(), '', 89);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 9);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant90(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode90Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourCocoa(), '', 90);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant91(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode91Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourCocoa(), '', 91);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant92(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode92Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBlack(), '', 92);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant93(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode93Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBlack(), '', 93);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant94(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode94Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBlack(), '', 94);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant95(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode95Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourBlack(), '', 95);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant96(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode96Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourBlack(), '', 96);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant97(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode97Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourBlack(), '', 97);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant98(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode98Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPink(), '', 98);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPeggNebulaVariant99(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode99Tok(), ItemModule.CreateItemSkirtPeggNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPink(), '', 99);

        exit(ItemVariantGlobal);
    end;

    // Item: 1010073
    // Item: 1020096
    procedure CreateItemBlousePeruVerveVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeruVerveVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeruVerveVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeruVerveVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeruVerveVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourGold(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeruVerveVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlousePeruVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourGold(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourGold(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourGold(), ColourModule.CreateStatisticColourGold(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourGold(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseBoliviaVerveVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlouseBoliviaVerve(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourGold(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 1020099
    procedure CreateItemBlousePeggyNebulaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousePeggyNebulaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemBlousePeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 1030072
    procedure CreateItemPantQuasarVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantQuasarVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemPantQuasar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1030076
    procedure CreateItemCarolinePulseVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourRed(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourRed(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourRed(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCarolinePulseVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemCarolinePulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourRed(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1040223
    procedure CreateItemJeansPantheon2Variant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJeansPantheon2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJeansPantheon2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJeansPantheon2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJeansPantheon2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJeansPantheon2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJeansPantheon(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansPantheon2Variant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJeansPantheon(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 1040227
    procedure CreateItemPantBrendaPulse2Variant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourCocoa(), ColourModule.CreateStatisticColourBrown(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourCocoa(), ColourModule.CreateStatisticColourBrown(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourCocoa(), ColourModule.CreateStatisticColourBrown(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourCocoa(), ColourModule.CreateStatisticColourBrown(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourCocoa(), ColourModule.CreateStatisticColourBrown(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourTerra(), ColourModule.CreateStatisticColourBrown(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourTerra(), ColourModule.CreateStatisticColourBrown(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourTerra(), ColourModule.CreateStatisticColourBrown(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourTerra(), ColourModule.CreateStatisticColourBrown(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlueBlack(), ColourModule.CreateStatisticColourBlue(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlueBlack(), ColourModule.CreateStatisticColourBlue(), 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlueBlack(), ColourModule.CreateStatisticColourBlue(), 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBlueBlack(), ColourModule.CreateStatisticColourBlue(), 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantBrendaPulse2Variant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemPantBrendaPulse2(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1050004
    procedure CreateItemShortsBermudaCapriDreamVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShortsBermudaCapriDream(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShortsBermudaCapriDreamVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShortsBermudaCapriDream(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShortsBermudaCapriDreamVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShortsBermudaCapriDream(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShortsBermudaCapriDreamVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShortsBermudaCapriDream(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShortsBermudaCapriDreamVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShortsBermudaCapriDream(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 1070102  
    procedure CreateItemSweatshirtVortexVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtVortexVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtVortexVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtVortexVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtVortexVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtVortexVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateSweatshirtVortex(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 1080001
    procedure CreateItemTshirtBasicRaimentVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtBasicRaimentVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTshirtBasicRaiment(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1080002
    procedure CreateItemTshirtShirtNexusVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtNexusVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTshirtShirtNexus(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1080208
    procedure CreateItemTshirtShirtRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTshirtShirtRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTshirtShirtRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTshirtShirtRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTshirtShirtRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1080209
    procedure CreateItemTshirtLotOpalVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTshirtLotOpal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtLotOpalVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTshirtLotOpal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtLotOpalVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTshirtLotOpal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtLotOpalVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTshirtLotOpal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1090201
    procedure CreateItemLongtopRhapsodyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLongtopRhapsodyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemLongtopRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 1100307
    procedure CreateItemVestRadiantVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourBeige(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourGreen(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourGreen(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourGreen(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestRadiantVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemVestRadiant(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1100308
    procedure CreateItemVestKopenhagenCrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourRedThird(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourKhaki(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourRedThird(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourRedThird(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourRedThird(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourRedThird(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourRedThird(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourKhaki(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourKhaki(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourKhaki(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourKhaki(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestKopenhagenCrestVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemVestKopenhagenCrest(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourKhaki(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1110410
    procedure CreateItemJacketNoirVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketNoirVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemJacketNoir(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourCognac(), ColourModule.CreateStatisticColourBrown(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1110411
    procedure CreateItemBlazerVortexVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlazerVortex(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerVortexVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlazerVortex(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerVortexVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlazerVortex(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerVortexVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlazerVortex(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1110412
    procedure CreateItemBlazerPeggyEpicVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerPeggyEpicVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemBlazerPeggyEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1110421
    procedure CreateItemJacketFurEdgeOdysseyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJacketFurEdgeOdysseyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemJacketFurEdgeOdyssey(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 1120016
    procedure CreateItemDressWithoutSleevesObsidianVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWithoutSleevesObsidianVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemDressWithoutSleevesObsidian(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1120111
    procedure CreateItemDressWhimsyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressWhimsyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemDressWhimsy(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1130001
    procedure CreateItemCostumeRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCostumeRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCostumeRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCostumeRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCostumeRift(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1130002
    procedure CreateItemCostumeEpicVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCostumeEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEpicVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCostumeEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEpicVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCostumeEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEpicVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCostumeEpic(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1130007
    procedure CreateItemSetPeggyNebulaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSetPeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSetPeggyNebulaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSetPeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSetPeggyNebulaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSetPeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSetPeggyNebulaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSetPeggyNebula(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourYellow(), ColourModule.CreateStatisticColourGold(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 1130008
    procedure CreateItemCostumeEleganceMirageVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCostumeEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourLilac(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEleganceMirageVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCostumeEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourLilac(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEleganceMirageVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCostumeEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourLilac(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEleganceMirageVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCostumeEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourLilac(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCostumeEleganceMirageVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCostumeEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourLilac(), 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 1150004
    procedure CreateItemSwimsuitOutdoorVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitOutdoorVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSwimsuitOutdoor(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1180001
    procedure CreateItemSwimsuitRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSwimsuitRiftVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSwimsuitRift(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1190010
    procedure CreateItemBodyZestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize115(), 11, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize120(), 12, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBodyZestVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemBodyZest(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1190011
    procedure CreateItemWalkiePetalVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemWalkiePetal(), SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize27(), 2, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWalkiePetalVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemWalkiePetal(), SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize31(), 6, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWalkiePetalVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemWalkiePetal(), SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize35(), 10, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 1220027
    procedure CreateItemBagRhapsodyVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBagRhapsodyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemBagRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1230200
    procedure CreateItemStableSilverRingElysiumVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17Half(), 40, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18Half(), 60, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize20(), 80, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize21(), 90, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize22(), 100, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemStableSilverRingElysiumVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemStableSilverRingElysium(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize23(), 110, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1230941
    procedure CreateItemRingDreamVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17Half(), 40, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18Half(), 60, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize21(), 90, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17Half(), 40, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18Half(), 60, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize21(), 90, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize23(), 110, ColourModule.CreateColourBronze(), ColourModule.CreateStatisticColourOrange(), 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17Half(), 40, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18Half(), 60, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemRingDreamVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemRingDream(), SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1250001
    procedure CreateItemWomensShoesEleganceMirageVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemWomensShoesEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWomensShoesEleganceMirageVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemWomensShoesEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWomensShoesEleganceMirageVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemWomensShoesEleganceMirage(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 141508
    procedure CreateItemShirtPatternedMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlack(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlack(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlack(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlack(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlack(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlack(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlack(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlack(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlack(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourNavy(), ColourModule.CreateStatisticColourBlue(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtPatternedMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 141509
    procedure CreateItemShirtMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourPink(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourPink(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourPink(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourNavy(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourNavy(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourNavy(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourNavy(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourNavy(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourNavy(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourNavy(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourNavy(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourPink(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourNavy(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourNavy(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourNavy(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPink(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourPink(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourPink(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourPink(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourPink(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourPink(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourPink(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 141510
    procedure CreateItemShirtPatternedRetroMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlack(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtPatternedRetroMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtPatternedRetroMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 141511
    procedure CreateItemShirtStretchMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourLilac(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourLilac(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourLilac(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourLilac(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourLilac(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourLilac(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourLilac(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourLilac(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourLilac(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourLilac(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourLilac(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtStretchMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtStretchMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 141512
    procedure CreateItemShirtFinePatternMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlack(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlack(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlack(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlack(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlack(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlack(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlack(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlack(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10, ColourModule.CreateColourBlack(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourBlack(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtFinePatternMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 1418559006
    procedure CreateItemPumpsStellarVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize405Dec(), 10, ColourModule.CreateColourWhite(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize41(), 11, ColourModule.CreateColourWhite(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourRed(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize365Dec(), 2, ColourModule.CreateColourRed(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize37(), 3, ColourModule.CreateColourRed(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize375Dec(), 4, ColourModule.CreateColourRed(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize38(), 5, ColourModule.CreateColourRed(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize385Dec(), 6, ColourModule.CreateColourRed(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize39(), 7, ColourModule.CreateColourRed(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize395Dec(), 8, ColourModule.CreateColourRed(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize365Dec(), 2, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize40(), 9, ColourModule.CreateColourRed(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize405Dec(), 10, ColourModule.CreateColourRed(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize41(), 11, ColourModule.CreateColourRed(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize36(), 1, ColourModule.CreateColourBlue(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize365Dec(), 2, ColourModule.CreateColourBlue(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize37(), 3, ColourModule.CreateColourBlue(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize375Dec(), 4, ColourModule.CreateColourBlue(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize38(), 5, ColourModule.CreateColourBlue(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize385Dec(), 6, ColourModule.CreateColourBlue(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize39(), 7, ColourModule.CreateColourBlue(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize37(), 3, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize395Dec(), 8, ColourModule.CreateColourBlue(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize40(), 9, ColourModule.CreateColourBlue(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize405Dec(), 10, ColourModule.CreateColourBlue(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize41(), 11, ColourModule.CreateColourBlue(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize375Dec(), 4, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize38(), 5, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize385Dec(), 6, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize39(), 7, ColourModule.CreateColourWhite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize395Dec(), 8, ColourModule.CreateColourWhite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPumpsStellarVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemPumpsStellar(), SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize40(), 9, ColourModule.CreateColourWhite(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 142002
    procedure CreateItemMensSuitSimonZephyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize26(), 12, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize27(), 13, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitSimonZephyrVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemMensSuitSimonZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 142003
    procedure CreateItemPulloverDidrickZeohyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWineRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDidrickZeohyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWineRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDidrickZeohyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWineRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDidrickZeohyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWineRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDidrickZeohyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourWineRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDidrickZeohyrVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPulloverDidrickZeohyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXXL(), 8, ColourModule.CreateColourWineRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 142004
    procedure CreateItemMensSuitFlintZephyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize26(), 12, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize27(), 13, ColourModule.CreateColourBlack(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize94(), 2, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3, ColourModule.CreateColourBlack(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize28(), 14, ColourModule.CreateColourBlack(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitFlintZephyrVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemMensSuitFlintZephyr(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 142005
    procedure CreateItemCardiganDwayneZephyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourAnthracite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCardiganDwayneZephyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourAnthracite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCardiganDwayneZephyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourAnthracite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCardiganDwayneZephyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourAnthracite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCardiganDwayneZephyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourAnthracite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCardiganDwayneZephyrVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemCardiganDwayneZephyr(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXXL(), 8, ColourModule.CreateColourAnthracite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 142006
    procedure CreateItemShirtElvioZephyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSkyBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourGraphite(), ColourModule.CreateStatisticColourGray(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourGraphite(), ColourModule.CreateStatisticColourGray(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourGraphite(), ColourModule.CreateStatisticColourGray(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourSkyBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourSkyBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourSkyBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGraphite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourGraphite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourGraphite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourGraphite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtElvioZephyrVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtElvioZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 142007
    procedure CreateItemShirtBlackLineBusinessZephyrVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlackLineBusinessZephyrVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlackLineBusinessZephyrVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlackLineBusinessZephyrVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlackLineBusinessZephyrVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 142008
    procedure CreateItemBlouseCarmenHarmonicVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlue(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseCarmenHarmonicVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemBlouseCarmenHarmonic(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 142013
    procedure CreateItemMenRugbySocksVelourVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemMenRugbySocksVelour(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMenRugbySocksVelourVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemMenRugbySocksVelour(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMenRugbySocksVelourVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemMenRugbySocksVelour(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 142014
    procedure CreateItemPocketSquareEonVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPocketSquareEon(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    // Item: 142015 
    procedure CreateItemBlackLeatherShoeCrystalVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize40(), 2, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize41(), 3, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize42(), 4, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize43(), 5, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize45(), 7, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize46(), 8, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlackLeatherShoeCrystalVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemBlackLeatherShoeCrystal(), SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize39(), 1, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 142502
    procedure CreateItemNecktieSlimMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemNecktieSlimMytikas(), SizeRunModule.CreateSizeRunOneSize(), '-', 0, ColourModule.CreateColourWineRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNecktieSlimMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemNecktieSlimMytikas(), SizeRunModule.CreateSizeRunOneSize(), '-', 0, ColourModule.CreateColourLilac(), '', 2);

        exit(ItemVariantGlobal);
    end;

    // Item: 143003
    procedure CreateItemShirtFinePatternParenMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourSkyBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSkyBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourSkyBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourSkyBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourSkyBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourSkyBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourSkyBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtFinePatternParenMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtFinePatternParenMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourSkyBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 143004
    procedure CreateItemShirtBlueCollarMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourWhite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtBlueCollarMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtBlueCollarMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourWhite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 143005
    procedure CreateItemShirtSuperSlimMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2, ColourModule.CreateColourBlackWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlackWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4, ColourModule.CreateColourBlackWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5, ColourModule.CreateColourBlackWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 6, ColourModule.CreateColourBlackWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7, ColourModule.CreateColourBlackWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8, ColourModule.CreateColourBlackWhite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtSuperSlimMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtSuperSlimMytikas(), SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9, ColourModule.CreateColourBlackWhite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 144003
    procedure CreateItemSoftSocksNovaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourWineRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourWineRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourWineRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourBrown(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBrown(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBrown(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourSand(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourSand(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSoftSocksNovaVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSoftSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourSand(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 144004
    procedure CreateItemSportQuarterNovaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSportQuarterNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourOrange(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportQuarterNovaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSportQuarterNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourOrange(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportQuarterNovaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSportQuarterNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourOrange(), '', 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 144005
    procedure CreateItemSportQuarter3PairNovaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSportQuarter3PairNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourSkyBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportQuarter3PairNovaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSportQuarter3PairNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourSkyBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportQuarter3PairNovaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSportQuarter3PairNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourSkyBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 144006
    procedure CreateItemSportSocksNovaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSportSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourGreen(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportSocksNovaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSportSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourGreen(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSportSocksNovaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSportSocksNova(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourGreen(), '', 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 1715000102
    procedure CreateItemDressMerleMystiqueVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemDressMerleMystique(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourGray(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressMerleMystiqueVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemDressMerleMystique(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourGray(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressMerleMystiqueVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemDressMerleMystique(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourGray(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDressMerleMystiqueVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemDressMerleMystique(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourGray(), '', 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 2010001
    procedure CreateItemFootballShoeRhapsodyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFootballShoeRhapsodyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemFootballShoeRhapsody(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourSilver(), ColourModule.CreateStatisticColourGray(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2010010
    procedure CreateItemTreckingShoeRadiantVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize125Dec(), 14, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize125Dec(), 14, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTreckingShoeRadiantVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTreckingShoeRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2010020
    procedure CreateItemShoeBerndRadiantVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShoeBerndRadiantVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShoeBerndRadiant(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2010021
    procedure CreateItemTwitchUnisexChromaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize125Dec(), 14, ColourModule.CreateColourWhite(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize13(), 15, ColourModule.CreateColourWhite(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTwitchUnisexChromaVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTwitchUnisexChroma(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2020045
    procedure CreateItemShirtKoutureVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize62(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtKoutureVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtKouture(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2030047
    procedure CreateItemPantCipherVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantCipherVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPantCipher(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 2030048
    // Item: 2030049
    procedure CreateItemDungareesEchoVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDungareesEchoVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemDungareesEcho(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 2030050
    procedure CreateItemDunagreesMosaicVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemDunagreesMosaicVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemDunagreesMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2040020
    procedure CreateItemJeansVividVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourRed(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourRed(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourRed(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourRed(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourRed(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourRed(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourRed(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourRed(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourOlive(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourOlive(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourOlive(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourSkyBlue(), ColourModule.CreateStatisticColourBlue(), 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlack(), 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW28(), 0, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW30(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJeansVividVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemJeansVivid(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourDarkStoned(), ColourModule.CreateStatisticColourBlue(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2040223
    procedure CreateItemLeeNevadalVanguardVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeNevadalVanguardVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemLeeNevadalVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 2040224
    procedure CreateItemLeePhoenixVanguardVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeePhoenixVanguardVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeePhoenixVanguardVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeePhoenixVanguardVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeePhoenixVanguardVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeePhoenixVanguardVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemLeePhoenixVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 2040225
    procedure CreateItemLeeBrooklynVanguardVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeBrooklynVanguardVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemLeeBrooklynVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourStoned(), ColourModule.CreateStatisticColourBlue(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 2040226
    procedure CreateItemLeeArizonaVanguardVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeArizonaVanguardVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeArizonaVanguardVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeArizonaVanguardVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeArizonaVanguardVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemLeeArizonaVanguardVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemLeeArizonaVanguard(), SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 2050303
    procedure CreateItemWorkJacketMosaicVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWorkJacketMosaicVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemWorkJacketMosaic(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2060058
    procedure CreateItemPulloverEtherealVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize62(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize64(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverEtherealVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemPulloverEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2070101
    procedure CreateItemSweatshirtEtherealVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSweatshirtEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtEtherealVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSweatshirtEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtEtherealVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSweatshirtEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSweatshirtEtherealVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSweatshirtEthereal(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 2080220
    procedure CreateItemTShirtRhapsodyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourSand(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourMocha(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourMocha(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtRhapsodyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourMocha(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2090001
    procedure CreateItemBlousonRadiantVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlousonRadiant(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousonRadiantVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlousonRadiant(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlousonRadiantVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlousonRadiant(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6, ColourModule.CreateColourBrown(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    // Item: 2100302
    procedure CreateItemVestOutdoorVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize62(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize64(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize66(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemVestOutdoorVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemVestOutdoor(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2110410
    procedure CreateItemWildbockJankerNexusVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize114(), 7, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemWildbockJankerNexusVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemWildbockJankerNexus(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5, ColourModule.CreateColourCopper(), ColourModule.CreateStatisticColourBrown(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2110411
    procedure CreateItemSaccoJankerWhimsyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSaccoJankerWhimsyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSaccoJankerWhimsyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSaccoJankerWhimsyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSaccoJankerWhimsyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSaccoJankerWhimsyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSaccoJankerWhimsy(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 2120040
    procedure CreateItemElegantStripedSuitRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemElegantStripedSuitRiftVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemElegantStripedSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 2120090
    procedure CreateItemClassicSuitRiftVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourGray(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize94(), 2, ColourModule.CreateColourGray(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3, ColourModule.CreateColourGray(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4, ColourModule.CreateColourGray(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5, ColourModule.CreateColourGray(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6, ColourModule.CreateColourGray(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize114(), 7, ColourModule.CreateColourGray(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize24(), 10, ColourModule.CreateColourGray(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourGray(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourGray(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourGray(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourGray(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourGray(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourGray(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourGray(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemClassicSuitRiftVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemClassicSuitRift(), SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize90(), 1, ColourModule.CreateColourGray(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2120093
    procedure CreateItemMensSuitEtherealVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlack(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize62(), 0, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemMensSuitEtherealVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemMensSuitEthereal(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 0, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2140002
    procedure CreateItemCoatTheoDreamVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCoatTheoDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatTheoDreamVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCoatTheoDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatTheoDreamVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCoatTheoDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatTheoDreamVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCoatTheoDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 2140011
    procedure CreateItemCoatKurtDreamVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCoatKurtDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatKurtDreamVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCoatKurtDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatKurtDreamVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCoatKurtDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCoatKurtDreamVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCoatKurtDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 2220000
    procedure CreateItemHandShoeParisSynergyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize7(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize8(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize7(), 3, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize8(), 5, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHandShoeParisSynergyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemHandShoeParisSynergy(), 'HS', SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourRed(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 2300006
    procedure CreateItemTieScarfVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTieScarf(), SizeRunModule.CreateSizeRunOneSize(), '-', 0, ColourModule.CreateColourBeige(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTieScarfVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTieScarf(), SizeRunModule.CreateSizeRunOneSize(), '-', 0, ColourModule.CreateColourGreen(), ColourModule.CreateStatisticColourGreen(), 2);

        exit(ItemVariantGlobal);
    end;

    // Item: 3000001
    procedure CreateItemSkiJacketNouveauVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiJacketNouveauVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkiJacketNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 3000002
    procedure CreateItemSkiPantNouveauVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlue(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiPantNouveauVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkiPantNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 3000003
    procedure CreateItemSkiKombiNouveauVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlack(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkiKombiNouveauVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkiKombiNouveau(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 302405
    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW32(), 0, ColourModule.CreateColourDarkStoned(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW34(), 0, ColourModule.CreateColourDarkStoned(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW36(), 0, ColourModule.CreateColourDarkStoned(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW38(), 0, ColourModule.CreateColourDarkStoned(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW32(), 3, ColourModule.CreateColourDarkStoned(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW34(), 4, ColourModule.CreateColourDarkStoned(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW36(), 5, ColourModule.CreateColourDarkStoned(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSlimFitJeansOrlandoOdyseeVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW38(), 6, ColourModule.CreateColourDarkStoned(), '', 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 314279
    procedure CreateItemBlazerStructuredKnitOdyseeVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourSand(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerStructuredKnitOdyseeVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourSand(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerStructuredKnitOdyseeVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourSand(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerStructuredKnitOdyseeVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourSand(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerStructuredKnitOdyseeVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourSand(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlazerStructuredKnitOdyseeVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourSand(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000003
    procedure CreateItemSkirtRhapsodyVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize1(), 2, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize2(), 3, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize3(), 4, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize4(), 5, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize1(), 2, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize2(), 3, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize3(), 4, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemSkirtRhapsody(), CopyStr(SizeRunModule.CreateSizeRunOV20SIZES(), 1, 10), SizeModule.CreateSize4(), 5, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourLightGreen(), ColourModule.CreateStatisticColourGreen(), 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtRhapsodyVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemSkirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourPink(), ColourModule.CreateStatisticColourRed(), 44);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000004
    // Item: 5000005
    // Item: 5000009
    procedure CreateItemShirtModernFitKentMytikasVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlue(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourRed(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourRed(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlue(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 0, ColourModule.CreateColourBlue(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlue(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtModernFitKentMytikasVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtModernFitKentMytikas(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlue(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000010
    procedure CreateItemSkirtInstyleVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtInstyleVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkirtInstyle(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 8);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000011
    procedure CreateItemSkirtEtherealVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourWineRed(), ColourModule.CreateStatisticColourRed(), 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtEtherealVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSkirtEthereal(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourOlive(), ColourModule.CreateStatisticColourGreen(), 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000012
    procedure CreateItemHatStellarVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateWithoutColourInformation(), ColourModule.CreateStatisticColourNoColour(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHatStellarVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemHatStellar(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBlue(), '', 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000013
    // Item: 5000014
    // Item: 5000015
    // Item: 5000036
    procedure CreateItemPantDreamVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantDreamVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemPantDream(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000037
    // Item: 5000038
    // Item: 5000041
    // Item: 5000042
    // Item: 5000043
    // Item: 5000046
    procedure CreateItemSkirtCrazeVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourBeige(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCrazeVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourBeige(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCrazeVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourBeige(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCrazeVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourBeige(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCrazeVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourBeige(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCrazeVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtCraze(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourBeige(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000048
    procedure CreateItemTshirtShirtRhapsodyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRhapsodyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRhapsodyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRhapsodyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRhapsodyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTshirtShirtRhapsodyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTshirtShirtRhapsody(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000049
    // Item: 5000051
    // Item: 5000052
    // Item: 5000053
    // Item: 5000055
    // Item: 5000059
    // Item: 5000060
    procedure CreateItemTShirtDenserPoshVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourPeaGreen(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourPeaGreen(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourPeaGreen(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourAnthracite(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourAnthracite(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourAnthracite(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourAnthracite(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourAnthracite(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourAnthracite(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourPeaGreen(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourPeaGreen(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtDenserPoshVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTShirtDenserPosh(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourPeaGreen(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000063
    procedure CreateItemTShirtJiveNebulaVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourPeaGreen(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWineRed(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourWineRed(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourWineRed(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourAnthracite(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourAnthracite(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourAnthracite(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourAnthracite(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourAnthracite(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourAnthracite(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourPeaGreen(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourPeaGreen(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourPeaGreen(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourPeaGreen(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourPeaGreen(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourWineRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWineRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemTShirtJiveNebulaVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemTShirtJiveNebula(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWineRed(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000064
    procedure CreateItemShirtDrapesVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourGray(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourCocoa(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWineRed(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourGray(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourGray(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourGray(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourGray(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourGray(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourLightGreen(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourLightGreen(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtDrapesVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemShirtDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourCocoa(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000067
    procedure CreateItemHikingBootsWsCrimsonVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize35Dec(), 2, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize8(), 11, ColourModule.CreateColourWhite(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize85Dec(), 12, ColourModule.CreateColourWhite(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize9(), 13, ColourModule.CreateColourWhite(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize4(), 3, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize45Dec(), 4, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize5(), 5, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize55Dec(), 6, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize6(), 7, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize65Dec(), 8, ColourModule.CreateColourWhite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize7(), 9, ColourModule.CreateColourWhite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootsWsCrimsonVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemHikingBootsWsCrimson(), SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize75Dec(), 10, ColourModule.CreateColourWhite(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000068
    procedure CreateItemHikingBootCrimsonVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateWithoutColourInformation(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateWithoutColourInformation(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateWithoutColourInformation(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateWithoutColourInformation(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize13(), 15, ColourModule.CreateWithoutColourInformation(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateColourWhite(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourWhite(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourWhite(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourWhite(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourWhite(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourWhite(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateWithoutColourInformation(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourWhite(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourWhite(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourWhite(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourWhite(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourWhite(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourWhite(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize13(), 15, ColourModule.CreateColourWhite(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateColourYellow(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourYellow(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourYellow(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateWithoutColourInformation(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourYellow(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourYellow(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourYellow(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourYellow(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourYellow(), '', 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourYellow(), '', 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourYellow(), '', 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12, ColourModule.CreateColourYellow(), '', 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13, ColourModule.CreateColourYellow(), '', 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize13(), 15, ColourModule.CreateColourYellow(), '', 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateWithoutColourInformation(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateWithoutColourInformation(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateWithoutColourInformation(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateWithoutColourInformation(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateWithoutColourInformation(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemHikingBootCrimsonVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemHikingBootCrimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateWithoutColourInformation(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000069
    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateColourGreen(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourGreen(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourGreen(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourGreen(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourGreen(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourGreen(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourGreen(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourGray(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6, ColourModule.CreateColourGray(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7, ColourModule.CreateColourGray(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8, ColourModule.CreateColourGray(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourGreen(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9, ColourModule.CreateColourGray(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10, ColourModule.CreateColourGray(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11, ColourModule.CreateColourGray(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourGreen(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourGreen(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2, ColourModule.CreateColourGray(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3, ColourModule.CreateColourGray(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4, ColourModule.CreateColourGray(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5, ColourModule.CreateColourGray(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemAllTerrainMerinoIndex4CrimsonVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1, ColourModule.CreateColourGreen(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000070
    procedure CreateItemCertifiedFleeceStyleVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlue(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlack(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlue(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXXL(), 8, ColourModule.CreateColourBlue(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1, ColourModule.CreateColourBlack(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXXL(), 8, ColourModule.CreateColourBlack(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlue(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlue(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlue(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCertifiedFleeceStyleVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemCertifiedFleeceStyle(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000071
    procedure CreateItemNitroTeamEnchantVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize152(), 1, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNitroTeamEnchantVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize155(), 2, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNitroTeamEnchantVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize157(), 3, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNitroTeamEnchantVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize159(), 4, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNitroTeamEnchantVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize162(), 5, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemNitroTeamEnchantVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemNitroTeamEnchant(), SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize165(), 6, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000072
    procedure CreateItemJoggingSuitXFitRhapsodyVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourGreen(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourLilac(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourLilac(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourLilac(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourLilac(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourLilac(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourGreen(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourGreen(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourGreen(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourGreen(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourGreen(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8, ColourModule.CreateColourGreen(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourLilac(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemJoggingSuitXFitRhapsodyVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourLilac(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000073
    procedure CreateItemSkirtCraze3Variant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtCraze3(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCraze3Variant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtCraze3(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCraze3Variant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtCraze3(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCraze3Variant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtCraze3(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtCraze3Variant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtCraze3(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000075
    // Item: 5000077
    procedure CreateItemSkirtPulseVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourLightGreen(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourLightGreen(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourLightGreen(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourLightGreen(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourLightGreen(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourLightGreen(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSkirtPulseVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSkirtPulse(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7, ColourModule.CreateColourLightGreen(), '', 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000078
    // Item: 5000083
    procedure CreateItemOuterFabricD51963CrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemOuterFabricD51963Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemOuterFabricD51963CrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemOuterFabricD51963Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourGray(), '', 2);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000084
    procedure CreateItemPremiumYarn30CrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPremiumYarn30Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn30CrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPremiumYarn30Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBlack(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn30CrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPremiumYarn30Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn30CrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPremiumYarn30Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBeige(), '', 4);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000085
    procedure CreateItemPremiumYarn50CrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPremiumYarn50Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourPink(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn50CrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPremiumYarn50Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBlue(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn50CrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPremiumYarn50Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn50CrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPremiumYarn50Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBeige(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn50CrestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPremiumYarn50Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000086
    procedure CreateItemPremiumYarn75CrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPremiumYarn75Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn75CrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPremiumYarn75Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourGray(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn75CrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPremiumYarn75Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn75CrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPremiumYarn75Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBeige(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPremiumYarn75CrestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPremiumYarn75Crest(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourBlack(), '', 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000087
    procedure CreateItemZipperBandElasticVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourBlue(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourBlue(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourBlue(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourBlue(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourBlue(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize20(), 60, ColourModule.CreateColourBlue(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize22(), 70, ColourModule.CreateColourBlue(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize24(), 80, ColourModule.CreateColourBlue(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize26(), 90, ColourModule.CreateColourBlue(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize20(), 60, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize22(), 70, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize24(), 80, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperBandElasticVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemZipperBandElastic(), SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize26(), 90, ColourModule.CreateColourRed(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000088
    procedure CreateItemSizelabelDetailVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSizelabelDetail(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000089
    procedure CreateItemCareLabelVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCareLabel(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000090
    procedure CreateItemHangtagVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemHangtag(), SizeRunModule.CreateSizeRunNoSizeSmall(), '-', 0, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000091
    procedure CreateItemZipperCrestVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourRed(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourGray(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourGray(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourGray(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize20(), 60, ColourModule.CreateColourGray(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize22(), 70, ColourModule.CreateColourGray(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourRed(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourRed(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourRed(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize20(), 60, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize22(), 70, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourGray(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemZipperCrestVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemZipperCrest(), SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourGray(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000092
    procedure CreateItemCupBraPetalVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWineRed(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant100(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode100Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWhite(), '', 100);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant101(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode101Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourRed(), '', 101);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant102(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode102Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourRed(), '', 102);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant103(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode103Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourRed(), '', 103);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant104(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode104Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourRed(), '', 104);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant105(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode105Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWineRed(), '', 105);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant106(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode106Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWineRed(), '', 106);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant107(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode107Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWineRed(), '', 107);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant108(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode108Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWineRed(), '', 108);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant109(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode109Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourBlack(), '', 109);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWineRed(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant110(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode110Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourBlack(), '', 110);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant111(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode111Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourBlack(), '', 111);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant112(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode112Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourBlack(), '', 112);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant113(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode113Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), '', 113);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant114(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode114Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWhite(), '', 114);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant115(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode115Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWhite(), '', 115);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant116(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode116Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize115(), 11, ColourModule.CreateColourWhite(), '', 116);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant117(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode117Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourRed(), '', 117);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant118(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode118Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourRed(), '', 118);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant119(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode119Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourRed(), '', 119);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWineRed(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant120(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode120Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize115(), 11, ColourModule.CreateColourRed(), '', 120);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant121(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode121Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWineRed(), '', 121);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant122(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode122Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWineRed(), '', 122);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant123(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode123Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourWineRed(), '', 123);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant124(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode124Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize115(), 11, ColourModule.CreateColourWineRed(), '', 124);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant125(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode125Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourBlack(), '', 125);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant126(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode126Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourBlack(), '', 126);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant127(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode127Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize110(), 10, ColourModule.CreateColourBlack(), '', 127);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant128(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode128Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize115(), 11, ColourModule.CreateColourBlack(), '', 128);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1, ColourModule.CreateColourBlack(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourBlack(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourBlack(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourBlack(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWhite(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourRed(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourRed(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourRed(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourRed(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourWineRed(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWineRed(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWineRed(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWineRed(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourBlack(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourBlack(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourBlack(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourBlack(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWhite(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), '', 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), '', 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), '', 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourRed(), '', 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourRed(), '', 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourRed(), '', 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourRed(), '', 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourWineRed(), '', 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWineRed(), '', 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWineRed(), '', 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWineRed(), '', 44);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant45(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode45Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourBlack(), '', 45);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant46(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode46Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourBlack(), '', 46);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourBlack(), '', 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourBlack(), '', 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant49(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode49Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWhite(), '', 49);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1, ColourModule.CreateColourRed(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant50(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode50Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), '', 50);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant51(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode51Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), '', 51);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), '', 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant53(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode53Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourRed(), '', 53);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant54(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode54Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourRed(), '', 54);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant55(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode55Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourRed(), '', 55);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant56(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode56Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourRed(), '', 56);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant57(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode57Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourWineRed(), '', 57);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant58(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode58Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWineRed(), '', 58);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant59(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode59Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWineRed(), '', 59);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2, ColourModule.CreateColourRed(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant60(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode60Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWineRed(), '', 60);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant61(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode61Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourBlack(), '', 61);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant62(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode62Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourBlack(), '', 62);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant63(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode63Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourBlack(), '', 63);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant64(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode64Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourBlack(), '', 64);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant65(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode65Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWhite(), '', 65);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant66(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode66Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), '', 66);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant67(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode67Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), '', 67);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant68(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode68Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), '', 68);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant69(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode69Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourRed(), '', 69);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3, ColourModule.CreateColourRed(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant70(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode70Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourRed(), '', 70);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant71(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode71Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourRed(), '', 71);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant72(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode72Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourRed(), '', 72);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant73(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode73Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourWineRed(), '', 73);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant74(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode74Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWineRed(), '', 74);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant75(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode75Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWineRed(), '', 75);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant76(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode76Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWineRed(), '', 76);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant77(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode77Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize85(), 5, ColourModule.CreateColourBlack(), '', 77);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant78(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode78Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourBlack(), '', 78);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant79(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode79Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourBlack(), '', 79);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4, ColourModule.CreateColourRed(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant80(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode80Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourBlack(), '', 80);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant81(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode81Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWhite(), '', 81);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant82(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode82Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), '', 82);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant83(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode83Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), '', 83);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant84(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode84Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWhite(), '', 84);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant85(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode85Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourRed(), '', 85);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant86(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode86Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourRed(), '', 86);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant87(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode87Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourRed(), '', 87);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant88(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode88Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourRed(), '', 88);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant89(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode89Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourWineRed(), '', 89);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1, ColourModule.CreateColourWineRed(), '', 9);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant90(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode90Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWineRed(), '', 90);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant91(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode91Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWineRed(), '', 91);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant92(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode92Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWineRed(), '', 92);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant93(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode93Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize90(), 6, ColourModule.CreateColourBlack(), '', 93);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant94(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode94Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourBlack(), '', 94);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant95(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode95Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourBlack(), '', 95);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant96(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode96Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourBlack(), '', 96);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant97(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode97Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize95(), 7, ColourModule.CreateColourWhite(), '', 97);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant98(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode98Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize100(), 8, ColourModule.CreateColourWhite(), '', 98);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCupBraPetalVariant99(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode99Tok(), ItemModule.CreateItemCupBraPetal(), SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize105(), 9, ColourModule.CreateColourWhite(), '', 99);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000093
    procedure CreateItemFrehUpVervoVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourYellow(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourYellow(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourYellow(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFrehUpVervoVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemFrehUpVervo(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000094
    procedure CreateItemSatinLook20VervoVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourNavy(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourGray(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourGray(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourGray(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant13(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode13Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourGray(), '', 13);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourGray(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourAnthracite(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant16(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode16Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourAnthracite(), '', 16);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourAnthracite(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourAnthracite(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant19(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode19Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourAnthracite(), '', 19);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourNavy(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourAnthracite(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourAnthracite(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant22(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode22Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourBlack(), '', 22);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourBlack(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourBlack(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant25(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode25Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourBlack(), '', 25);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant26(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode26Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourBlack(), '', 26);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant27(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode27Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourBlack(), '', 27);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant28(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode28Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourBlack(), '', 28);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant29(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode29Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourBahama(), '', 29);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourNavy(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant30(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode30Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourBahama(), '', 30);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant31(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode31Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourBahama(), '', 31);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant32(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode32Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourBahama(), '', 32);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant33(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode33Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourBahama(), '', 33);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant34(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode34Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourBahama(), '', 34);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant35(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode35Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourBahama(), '', 35);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant36(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode36Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourAcapulco(), '', 36);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant37(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode37Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourAcapulco(), '', 37);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant38(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode38Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourAcapulco(), '', 38);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant39(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode39Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourAcapulco(), '', 39);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourNavy(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant40(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode40Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourAcapulco(), '', 40);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant41(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode41Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourAcapulco(), '', 41);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant42(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode42Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourAcapulco(), '', 42);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant43(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode43Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourEspresso(), '', 43);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant44(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode44Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourEspresso(), '', 44);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant45(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode45Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourEspresso(), '', 45);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant46(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode46Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourEspresso(), '', 46);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant47(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode47Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourEspresso(), '', 47);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant48(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode48Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourEspresso(), '', 48);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant49(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode49Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourEspresso(), '', 49);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourNavy(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant50(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode50Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourPlatinum(), '', 50);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant51(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode51Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourPlatinum(), '', 51);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant52(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode52Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourPlatinum(), '', 52);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant53(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode53Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourPlatinum(), '', 53);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant54(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode54Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourPlatinum(), '', 54);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant55(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode55Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourPlatinum(), '', 55);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant56(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode56Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourPlatinum(), '', 56);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant57(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode57Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourGraphite(), '', 57);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant58(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode58Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourGraphite(), '', 58);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant59(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode59Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourGraphite(), '', 59);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourNavy(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant60(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode60Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourGraphite(), '', 60);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant61(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode61Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourGraphite(), '', 61);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant62(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode62Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourGraphite(), '', 62);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant63(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode63Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourGraphite(), '', 63);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant64(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode64Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourCandy(), '', 64);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant65(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode65Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourCandy(), '', 65);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant66(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode66Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0, ColourModule.CreateColourCandy(), '', 66);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant67(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode67Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0, ColourModule.CreateColourCandy(), '', 67);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant68(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode68Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0, ColourModule.CreateColourCandy(), '', 68);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant69(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode69Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0, ColourModule.CreateColourCandy(), '', 69);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourNavy(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant70(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode70Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0, ColourModule.CreateColourCandy(), '', 70);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0, ColourModule.CreateColourGray(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemSatinLook20VervoVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemSatinLook20Vervo(), SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0, ColourModule.CreateColourGray(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000095
    procedure CreateItemFlyAndCare40VervoVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourNavy(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant10(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode10Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourMocha(), '', 10);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourCashmere(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourCashmere(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourNavy(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourComplexion(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourComplexion(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourGraphite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourGraphite(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFlyAndCare40VervoVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemFlyAndCare40Vervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0, ColourModule.CreateColourMocha(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000096
    procedure CreateItemCountryClubVervoVariant11(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode11Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourMustard(), '', 11);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant12(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode12Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourMustard(), '', 12);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant14(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode14Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourDarkForest(), '', 14);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant15(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode15Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourDarkForest(), '', 15);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant17(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode17Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourMellowFig(), '', 17);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant18(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode18Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourMellowFig(), '', 18);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBrown(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant20(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode20Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBlueTeal(), '', 20);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant21(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode21Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBlueTeal(), '', 21);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant23(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode23Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourSoftMustard(), '', 23);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant24(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode24Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourSoftMustard(), '', 24);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBrown(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourAnthracite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourAnthracite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant8(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode8Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBlack(), '', 8);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemCountryClubVervoVariant9(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode9Tok(), ItemModule.CreateItemCountryClubVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBlack(), '', 9);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000097
    procedure CreateItemFinestCottonMerinoWoolVervoVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourAnthracite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFinestCottonMerinoWoolVervoVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourAnthracite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFinestCottonMerinoWoolVervoVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourBlack(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFinestCottonMerinoWoolVervoVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourBlack(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFinestCottonMerinoWoolVervoVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0, ColourModule.CreateColourNavySecond(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemFinestCottonMerinoWoolVervoVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0, ColourModule.CreateColourNavySecond(), '', 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 5000098
    procedure CreateItemShirtMytikas2Variant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 0, ColourModule.CreateColourWhite(), '', 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 0, ColourModule.CreateColourWhite(), '', 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 0, ColourModule.CreateColourWhite(), '', 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 0, ColourModule.CreateColourWhite(), '', 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 0, ColourModule.CreateColourWhite(), '', 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 0, ColourModule.CreateColourWhite(), '', 6);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemShirtMytikas2Variant7(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode7Tok(), ItemModule.CreateItemShirtMytikas2(), SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 0, ColourModule.CreateColourWhite(), '', 7);

        exit(ItemVariantGlobal);
    end;

    // Item: 70078
    procedure CreateItemPulloverDrapesVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPulloverDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDrapesVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPulloverDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDrapesVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPulloverDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDrapesVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPulloverDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPulloverDrapesVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPulloverDrapes(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 5);

        exit(ItemVariantGlobal);
    end;

    // Item: 70080
    procedure CreateItemPantsWinterDrapesVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsWinterDrapesVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsWinterDrapesVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsWinterDrapesVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsWinterDrapesVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemPantsWinterDrapesVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemPantsWinterDrapes(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6, ColourModule.CreateColourCream(), ColourModule.CreateStatisticColourBeige(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 70082
    procedure CreateItemBlouseThreadsVariant1(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 1);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseThreadsVariant2(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseThreadsVariant3(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 3);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseThreadsVariant4(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 4);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseThreadsVariant5(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 5);

        exit(ItemVariantGlobal);
    end;

    procedure CreateItemBlouseThreadsVariant6(): Record "Item Variant"
    begin
        Clear(ItemVariantGlobal);
        CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode6Tok(), ItemModule.CreateItemBlouseThreads(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 6);

        exit(ItemVariantGlobal);
    end;

    // Item: 70083
    // Item: 70084
    // Item: 70085
    // Item: 70086
    // Item: 70087
    // Item: 70088
    // Item: 700891
    local procedure CreateItemVariant(var ItemVariant: Record "Item Variant"; Code: Code[10]; ItemNo: Code[20]; SizeRun: Code[10]; Size: Code[10]; SequenceSize: Integer; Colour: Code[35]; StatisticColorCode: Code[10]; Sequence: Integer)
    begin
        if not ItemGlobal.Get(ItemNo) then
            exit;

        if ItemVariant.Get(ItemNo, Code) then
            exit; // Variant already exists

        ItemVariant.Init();
        ItemVariant.Validate(Code, Code);
        ItemVariant.Validate("Item No.", ItemNo);
        ItemVariant.Validate("BET FN Size Run", SizeRun);
        ItemVariant.Validate("BET FN Size", Size);
        ItemVariant.Validate("BET FN Sequence Size", SequenceSize);
        ItemVariant.Validate("BET FN Colour", Colour);
        ItemVariant.Validate("BET FN Statistic Colour Code", StatisticColorCode);
        ItemVariant.Validate("BET FN Sequence", Sequence);
        ItemVariant.Validate("Description", ItemGlobal.Description);
        ItemVariant.Insert(true);
    end;
}
