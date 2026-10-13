namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
codeunit 5594417 "Create Item Category Size Run"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Category Size Run" = ri;

    var
        BETFNItemCategorySizeRunGlobal: Record "BET FN Item Category Size Run";
        ItemCategoryModule: Codeunit "Create Item Category";
        SizeRunModule: Codeunit "Create Size Run";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateMinimalMappings();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateExtendedMappings();
    end;

    local procedure CreateMinimalMappings()
    begin
        // Women - Apparel
        CreateItemCategorySkirtsForSizeRunWomensSize34to56();
        CreateItemCategoryBlouseForSizeRunWomensSize34to56();
        CreateItemCategoryPantForSizeRunWomensSize34to56();
        CreateItemCategoryJeansForSizeRunJeansLength30();
        CreateItemCategoryShortsBermudaCapriForSizeRunWomensSize34to56();
        CreateItemCategoryPulloverForSizeRunWomensSize34to56();
        CreateItemCategorySweatshirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryShirtForSizeRunWomensSize34to56();
        CreateItemCategoryTopLongTopForSizeRunWomensSize34to56();
        CreateItemCategoryVestForSizeRunWomensSize34to56();
        CreateItemCategoryJacketBlazerForSizeRunWomensSize34to56();
        CreateItemCategoryDressForSizeRunWomensSize34to56();
        CreateItemCategoryCostumeForSizeRunWomensSize34to56();
        CreateItemCategoryCoatForSizeRunWomensSize34to56();
        CreateItemCategoryPantsSuitForSizeRunWomensSize34to56();
        CreateItemCategoryJoggingSuitForSizeRunWomensSize34to56();
        CreateItemCategorySwimwearForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryLingeriBodiceForSizeRunUnisexXxsToXxxl();

        // Women - Accessories & Shoes
        CreateItemCategoryScarfForSizeRunOneSize();
        CreateItemCategoryBagForSizeRunOneSize();
        CreateItemCategoryRingForSizeRunRings15to23();
        CreateItemCategoryWomensShoesForSizeRunWomensShoesEu36to42();
        CreateItemCategoryWomensSocksForSizeRunSocksEu36to46();
        CreateItemCategoryWomensTightsForSizeRunWomensSize34to56();
        CreateItemCategoryWomensKneeSocksForSizeRunKneeSocks();

        // Men
        CreateItemCategoryMensShoesForSizeRunMensShoesEu39to47();
        CreateItemCategoryMensShirtForSizeRunMensSize44to66();
        CreateItemCategoryMensPantForSizeRunMensSize44to66();
        CreateItemCategoryMensJeansForSizeRunJeansLength32();
        CreateItemCategoryMensJacketForSizeRunMensSize44to66();
        CreateItemCategoryMensPulloverForSizeRunMensSize44to66();
        CreateItemCategoryMensSweatshirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensTShirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensBlouseForSizeRunMensSize44to66();
        CreateItemCategoryMensVestForSizeRunMensSize44to66();
        CreateItemCategoryMensJacketJacketForSizeRunMensSize44to66();
        CreateItemCategoryMensSuitForSizeRunMensSize44to66();
        CreateItemCategoryMensCoatForSizeRunMensSize44to66();

        // Men - Accessories & Sport
        CreateItemCategoryMensSocksForSizeRunSoeSocksUk9to13();
        CreateItemCategoryMensKneeSocksForSizeRunKneeSocks();
        CreateItemCategoryGloveForSizeRunGloves6to13();
        CreateItemCategoryATCForSizeRunMensShoesEu39to47();
        CreateItemCategorySocksForSizeRunSocksNormalSizes();
        CreateItemCategoryRoadJacketsForSizeRunMensSize44to66();
        CreateItemCategorySnowboardsForSizeRunSkisSnowboards();
        CreateItemCategoryNecktieForSizeRunOneSize();
        CreateItemCategoryPocketSquareForSizeRunOneSize();
        CreateItemCategoryHatForSizeRunOneSize();

        // Other
        CreateItemCategoryOpticsForSizeRunOneSize();
        CreateItemCategoryBabyFashionForSizeRunChildrensSize86to176();
        CreateItemCategoryBookForSizeRunOneSize();

        // Raw materials
        CreateItemCategoryMetalButtonsForSizeRunOneSize();
        CreateItemCategorySizeLabelForSizeRunOneSize();
        CreateItemCategoryCareLabelForSizeRunOneSize();
        CreateItemCategoryRegularHangtagForSizeRunOneSize();
        CreateItemCategorySewingThreadForSizeRunLengthIngredients();
        CreateItemCategoryDenimYarnExtraThickForSizeRunLengthIngredients();
        CreateItemCategoryElasticBandFlatForSizeRunLengthIngredients();
        CreateItemCategoryNylonSpiralZipperNo3ForSizeRunMiddleZipper();
        CreateItemCategoryFinelyWovenForSizeRunLengthIngredients();
        CreateItemCategoryInfoZipperTagForSizeRunZipper();
        CreateItemCategoryFleeceForSizeRunLengthIngredients();
        CreateItemCategoryLiningForSizeRunLengthIngredients();
        CreateItemCategoryEmbroideryForSizeRunLengthIngredients();
    end;

    local procedure CreateExtendedMappings()
    begin
        // Women - Apparel
        CreateItemCategorySkirtsForSizeRunOV20SIZES();
        CreateItemCategorySkirtsForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryBlouseForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryPantForSizeRunWomens();
        CreateItemCategoryPantForSizeRunOV20SIZES();
        CreateItemCategoryPantForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryJeansForSizeRunJeansLength28();
        CreateItemCategoryJeansForSizeRunJeansLength29();
        CreateItemCategoryJeansForSizeRunJeansLength31();
        CreateItemCategoryJeansForSizeRunJeansLength32();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeA();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeB();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeC();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeD();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeE();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeF();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeG();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeH();
        CreateItemCategoryPulloverForSizeRunUnisexXxsToXxxl();
        CreateItemCategorySweatshirtForSizeRunWomensSize34to56();
        CreateItemCategoryShirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryTopLongTopForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryVestForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryJacketBlazerForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryDressForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryDressForSizeRunOV20SIZES();
        CreateItemCategoryCostumeForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryCoatForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryCoatForSizeRunHU();
        CreateItemCategoryPantsSuitForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryJoggingSuitForSizeRunUnisexXxsToXxxl();
        CreateItemCategorySwimwearForSizeRunCupsizeA();
        CreateItemCategorySwimwearForSizeRunCupsizeB();
        CreateItemCategorySwimwearForSizeRunCupsizeC();
        CreateItemCategorySwimwearForSizeRunCupsizeD();
        CreateItemCategorySwimwearForSizeRunCupsizeE();
        CreateItemCategorySwimwearForSizeRunCupsizeF();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeA();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeB();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeC();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeD();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeE();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeF();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeG();
        CreateItemCategoryLingeriBodiceForSizeRunCupsizeH();

        // Women - Accessories & Shoes
        CreateItemCategoryScarfForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryBagForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryWomensShoesForSizeRunWomensShoesUk3to8();
        CreateItemCategoryWomensSocksForSizeRunSocksNormalSizes();
        CreateItemCategoryWomensSocksForSizeRunSoeSocksUk9to13();
        CreateItemCategoryWomensSocksForSizeRunSokSocksUk9to13();
        CreateItemCategoryWomensTightsForSizeRunOneSize();
        CreateItemCategoryWomensKneeSocksForSizeRunSocksNormalSizes();

        // Men
        CreateItemCategoryMensShoesForSizeRunMensShoesUk6to13();
        CreateItemCategoryMensShirtForSizeRunCollarWidthMensShirt();
        CreateItemCategoryMensShirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensPantForSizeRunMensInter90to114();
        CreateItemCategoryMensPantForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensJeansForSizeRunJeansLength28();
        CreateItemCategoryMensJeansForSizeRunJeansLength29();
        CreateItemCategoryMensJeansForSizeRunJeansLength30();
        CreateItemCategoryMensJeansForSizeRunJeansLength31();
        CreateItemCategoryMensJeansForSizeRunJeansLength34();
        CreateItemCategoryMensJeansForSizeRunJeansLength36();
        CreateItemCategoryMensJeansForSizeRunJeansLength38();
        CreateItemCategoryMensJeansForSizeRunJeansLength40();
        CreateItemCategoryMensJeansForSizeRunJeansLength42();
        CreateItemCategoryMensJeansForSizeRunInch26to44();
        CreateItemCategoryMensJacketForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensPulloverForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensSweatshirtForSizeRunMensSize44to66();
        CreateItemCategoryMensTShirtForSizeRunMensSize44to66();
        CreateItemCategoryMensBlouseForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensVestForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensJacketJacketForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensCoatForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensCoatForSizeRunHU();

        // Men - Accessories & Sport
        CreateItemCategoryMensSocksForSizeRunSokSocksUk9to13();
        CreateItemCategoryMensSocksForSizeRunSocksNormalSizes();
        CreateItemCategoryMensKneeSocksForSizeRunSocksNormalSizes();
        CreateItemCategoryGloveForSizeRunOneSize();
        CreateItemCategoryATCForSizeRunMensShoesUk6to13();
        CreateItemCategorySocksForSizeRunSoeSocksUk9to13();
        CreateItemCategoryRoadJacketsForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryHatForSizeRunUnisexXxsToXxxl();

        // Other (ext-only categories)
        CreateItemCategoryBabyFashionForSizeRunKG2();
        CreateItemCategoryBabyFashionForSizeRunChildrensDs();
        CreateItemCategoryCareProductsForSizeRunCareProducts100to300ml();
        CreateItemCategorySalesRangesForSizeRunOneSize();

        // Raw materials
        CreateItemCategoryPlasticButtonsForSizeRunOneSize();
        CreateItemCategorySizeLabelForSizeRunLengthIngredients();
        CreateItemCategoryCareLabelForSizeRunLengthIngredients();
        CreateItemCategoryInfotagForSizeRunOneSize();
        CreateItemCategoryNylonSpiralZipperNo3ForSizeRunZipper();
    end;

    // ===== Women - Apparel =====

    procedure CreateItemCategorySkirtsForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySkirtsForSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunOV20SIZES());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySkirtsForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBlouseForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBlouse(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBlouseForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBlouse(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunWomens(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunWomens());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunOV20SIZES());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength28(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength28());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength29(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength29());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength30(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength30());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength31(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength31());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength32(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength32());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeA(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeA());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeB(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeB());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeC(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeC());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeD(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeD());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeE(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeE());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeF(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeF());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeG(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeG());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeH(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeH());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPulloverForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPullover(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPulloverForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPullover(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySweatshirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySweatshirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySweatshirtForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySweatshirt(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShirtForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShirt(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryTopLongTopForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryTopLongTop(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryTopLongTopForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryTopLongTop(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryVestForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryVest(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryVestForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryVest(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJacketBlazerForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJacketBlazer(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJacketBlazerForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJacketBlazer(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryDressForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryDress(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryDressForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryDress(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryDressForSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryDress(), SizeRunModule.CreateSizeRunOV20SIZES());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCostumeForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCostume(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCostumeForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCostume(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCoatForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCoat(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCoatForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCoat(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCoatForSizeRunHU(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCoat(), SizeRunModule.CreateHÜSizeRun());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantsSuitForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPantsSuit(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantsSuitForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPantsSuit(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJoggingSuitForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJoggingSuit(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJoggingSuitForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJoggingSuit(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeA(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeA());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeB(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeB());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeC(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeC());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeD(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeD());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeE(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeE());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunCupsizeF(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunCupsizeF());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeA(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeA());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeB(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeB());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeC(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeC());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeD(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeD());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeE(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeE());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeF(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeF());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeG(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeG());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLingeriBodiceForSizeRunCupsizeH(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLingeriBodice(), SizeRunModule.CreateSizeRunCupsizeH());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    // ===== Women - Accessories & Shoes =====

    procedure CreateItemCategoryScarfForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryScarf(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryScarfForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryScarf(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBagForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBag(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBagForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBag(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryRingForSizeRunRings15to23(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryRing(), SizeRunModule.CreateSizeRunRings15to23());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensShoesForSizeRunWomensShoesEu36to42(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensShoes(), SizeRunModule.CreateSizeRunWomensShoesEu36to42());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensShoesForSizeRunWomensShoesUk3to8(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensShoes(), SizeRunModule.CreateSizeRunWomensShoesUk3to8());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensSocksForSizeRunSocksEu36to46(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensSocks(), SizeRunModule.CreateSizeRunSocksEu36to46());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensSocksForSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensSocks(), SizeRunModule.CreateSizeRunSocksNormalSizes());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensSocksForSizeRunSoeSocksUk9to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensSocks(), SizeRunModule.CreateSizeRunSoeSocksUk9to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensSocksForSizeRunSokSocksUk9to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensSocks(), SizeRunModule.CreateSizeRunSokSocksUk9to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensTightsForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensTights(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensTightsForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensTights(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensKneeSocksForSizeRunKneeSocks(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), SizeRunModule.CreateSizeRunKneeSocks());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryWomensKneeSocksForSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), SizeRunModule.CreateSizeRunSocksNormalSizes());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    // ===== Men =====

    procedure CreateItemCategoryMensShoesForSizeRunMensShoesEu39to47(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensShoes(), SizeRunModule.CreateSizeRunMensShoesEu39to47());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensShoesForSizeRunMensShoesUk6to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensShoes(), SizeRunModule.CreateSizeRunMensShoesUk6to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensShirtForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensShirt(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensShirtForSizeRunCollarWidthMensShirt(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensShirt(), SizeRunModule.CreateSizeRunCollarWidthMensShirt());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensShirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensShirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPantForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPant(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPantForSizeRunMensInter90to114(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPant(), SizeRunModule.CreateSizeRunMensInter90to114());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPantForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPant(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength28(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength28());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength29(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength29());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength30(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength30());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength31(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength31());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength32(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength32());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength34(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength34());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength36(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength36());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength38(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength38());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength40(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength40());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunJeansLength42(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunJeansLength42());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJeansForSizeRunInch26to44(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJeans(), SizeRunModule.CreateSizeRunInch26to44());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJacketForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJacket(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJacketForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJacket(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPulloverForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPullover(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPulloverForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPullover(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensSweatshirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSweatshirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensSweatshirtForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSweatshirt(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensTShirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensTShirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensTShirtForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensTShirt(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensBlouseForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensBlouse(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensBlouseForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensBlouse(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensVestForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensVest(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensVestForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensVest(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJacketJacketForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJacketJacket(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensJacketJacketForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensJacketJacket(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensSuitForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSuit(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensCoatForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensCoat(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensCoatForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensCoat(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensCoatForSizeRunHU(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensCoat(), SizeRunModule.CreateHÜSizeRun());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    // ===== Men - Accessories & Sport =====

    procedure CreateItemCategoryMensSocksForSizeRunSoeSocksUk9to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSocks(), SizeRunModule.CreateSizeRunSoeSocksUk9to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensSocksForSizeRunSokSocksUk9to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSocks(), SizeRunModule.CreateSizeRunSokSocksUk9to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensSocksForSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensSocks(), SizeRunModule.CreateSizeRunSocksNormalSizes());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensKneeSocksForSizeRunKneeSocks(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensKneeSocks(), SizeRunModule.CreateSizeRunKneeSocks());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensKneeSocksForSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensKneeSocks(), SizeRunModule.CreateSizeRunSocksNormalSizes());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryGloveForSizeRunGloves6to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryGlove(), SizeRunModule.CreateSizeRunGloves6to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryGloveForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryGlove(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryATCForSizeRunMensShoesEu39to47(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryATC(), SizeRunModule.CreateSizeRunMensShoesEu39to47());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryATCForSizeRunMensShoesUk6to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryATC(), SizeRunModule.CreateSizeRunMensShoesUk6to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySocksForSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySocks(), SizeRunModule.CreateSizeRunSocksNormalSizes());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySocksForSizeRunSoeSocksUk9to13(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySocks(), SizeRunModule.CreateSizeRunSoeSocksUk9to13());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryRoadJacketsForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryRoadJackets(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryRoadJacketsForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryRoadJackets(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySnowboardsForSizeRunSkisSnowboards(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySnowboards(), SizeRunModule.CreateSizeRunSkisSnowboards());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryNecktieForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryNecktie(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPocketSquareForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPocketSquare(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryHatForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryHat(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryHatForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryHat(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    // ===== Other =====

    procedure CreateItemCategoryOpticsForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryOptics(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBabyFashionForSizeRunChildrensSize86to176(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBabyFashion(), SizeRunModule.CreateSizeRunChildrensSize86to176());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBabyFashionForSizeRunKG2(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBabyFashion(), SizeRunModule.CreateSizeRunKG2());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBabyFashionForSizeRunChildrensDs(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBabyFashion(), SizeRunModule.CreateSizeRunChildrensDs());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCareProductsForSizeRunCareProducts100to300ml(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCareProducts(), SizeRunModule.CreateSizeRunCareProducts100to300ml());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySalesRangesForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySalesRanges(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBookForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBook(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    // ===== Raw materials =====

    procedure CreateItemCategoryMetalButtonsForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMetalButtons(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPlasticButtonsForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPlasticButtons(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySizeLabelForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySizeLabel(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySizeLabelForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySizeLabel(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCareLabelForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCareLabel(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCareLabelForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCareLabel(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryRegularHangtagForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryRegularHangtag(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryInfotagForSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryInfotag(), SizeRunModule.CreateSizeRunOneSize());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySewingThreadForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySewingThread(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryDenimYarnExtraThickForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryDenimYarnExtraThick(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryElasticBandFlatForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryElasticBandFlat(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryNylonSpiralZipperNo3ForSizeRunMiddleZipper(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), SizeRunModule.CreateSizeRunMiddleZipper());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryNylonSpiralZipperNo3ForSizeRunZipper(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), SizeRunModule.CreateSizeRunZipper());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryFinelyWovenForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryFinelyWoven(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryInfoZipperTagForSizeRunZipper(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryInfoZipperTag(), SizeRunModule.CreateSizeRunZipper());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryFleeceForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryFleece(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryLiningForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryLining(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryEmbroideryForSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryEmbroidery(), SizeRunModule.CreateSizeRunLengthIngredients());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    local procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCatCode: Code[20]; SizeRun: Code[10])
    begin
        if BETFNItemCategorySizeRun.Get(ItemCatCode, SizeRun) then
            exit;
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCatCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRun);
        BETFNItemCategorySizeRun.Insert(false);
    end;
}
