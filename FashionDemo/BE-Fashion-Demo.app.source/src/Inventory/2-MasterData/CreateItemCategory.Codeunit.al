namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
codeunit 5594419 "Create Item Category"
{
    Access = Internal;
    Permissions =
        tabledata Item = RIMD,
        tabledata "Item Category" = RIMD;

    var
        ItemCategoryGlobal: Record "Item Category";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        ItemLabels: Codeunit "Inventory Item Labels";
        DivisionModule: Codeunit "Create Division";
        MainWaregroupModule: Codeunit "Create Main Waregroup";




    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateItemCategorySkirts();
        CreateItemCategoryBlouse();
        CreateItemCategoryPant();
        CreateItemCategoryJeans();
        CreateItemCategoryShortsBermudaCapri();
        CreateItemCategoryPullover();
        CreateItemCategorySweatshirt();
        CreateItemCategoryShirt();
        CreateItemCategoryTopLongTop();
        CreateItemCategoryVest();
        CreateItemCategoryJacketBlazer();
        CreateItemCategoryDress();
        CreateItemCategoryCostume();
        CreateItemCategoryCoat();
        CreateItemCategoryPantsSuit();
        CreateItemCategoryJoggingSuit();
        CreateItemCategorySwimwear();
        CreateItemCategoryLingeriBodice();
        CreateItemCategoryScarf();
        CreateItemCategoryBag();
        CreateItemCategoryRing();
        CreateItemCategoryWomensShoes();
        CreateItemCategoryWomensSocks();
        CreateItemCategoryWomensTights();
        CreateItemCategoryWomensKneeSocks();
        CreateItemCategoryMensShoes();
        CreateItemCategoryMensShirt();
        CreateItemCategoryMensPant();
        CreateItemCategoryMensJeans();
        CreateItemCategoryMensJacket();
        CreateItemCategoryMensPullover();
        CreateItemCategoryMensSweatshirt();
        CreateItemCategoryMensTShirt();
        CreateItemCategoryMensBlouse();
        CreateItemCategoryMensVest();
        CreateItemCategoryMensJacketJacket();
        CreateItemCategoryMensSuit();
        CreateItemCategoryMensCoat();
        CreateItemCategoryMensSocks();
        CreateItemCategoryMensKneeSocks();
        CreateItemCategoryGlove();
        CreateItemCategoryATC();
        CreateItemCategorySocks();
        CreateItemCategoryRoadJackets();
        CreateItemCategorySnowboards();
        CreateItemCategoryNecktie();
        CreateItemCategoryPocketSquare();
        CreateItemCategoryHat();
        CreateItemCategoryOptics();
        CreateItemCategoryBabyFashion();
        CreateItemCategoryBook();
        CreateItemCategoryMetalButtons();
        CreateItemCategorySizeLabel();
        CreateItemCategoryCareLabel();
        CreateItemCategoryRegularHangtag();
        CreateItemCategorySewingThread();
        CreateItemCategoryDenimYarnExtraThick();
        CreateItemCategoryElasticBandFlat();
        CreateItemCategoryNylonSpiralZipperNo3();
        CreateItemCategoryFinelyWoven();
        CreateItemCategoryInfoZipperTag();
        CreateItemCategoryFleece();
        CreateItemCategoryLining();
        CreateItemCategoryEmbroidery();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateItemCategoryCareProducts();
        CreateItemCategorySalesRanges();
        CreateItemCategoryPlasticButtons();
        CreateItemCategoryInfotag();
    end;

    procedure CreateItemCategorySkirts(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory101Tok(), ItemLabels.GetSkirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryBlouse(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory102Tok(), ItemLabels.GetBlouseLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryPant(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory103Tok(), ItemLabels.GetPantLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryJeans(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensJeans(), ItemLabels.GetItemCategory104Tok(), ItemLabels.GetJeansLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryShortsBermudaCapri(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensSportwear(), ItemLabels.GetItemCategory105Tok(), ItemLabels.GetShortsBermudaCapriLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryPullover(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensBlousesKnitwear(), ItemLabels.GetItemCategory106Tok(), ItemLabels.GetPulloverLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySweatshirt(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensBlousesKnitwear(), ItemLabels.GetItemCategory107Tok(), ItemLabels.GetSweatshirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryShirt(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensBlousesKnitwear(), ItemLabels.GetItemCategory108Tok(), ItemLabels.GetShirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryTopLongTop(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensBlousesKnitwear(), ItemLabels.GetItemCategory109Tok(), ItemLabels.GetTopLongTopLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryVest(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory110Tok(), ItemLabels.GetVestLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryJacketBlazer(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory111Tok(), ItemLabels.GetJacketBlazerLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryDress(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory112Tok(), ItemLabels.GetDressLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryCostume(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory113Tok(), ItemLabels.GetCostumeLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryCoat(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory114Tok(), ItemLabels.GetCoatLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryPantsSuit(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensOuterWear(), ItemLabels.GetItemCategory115Tok(), ItemLabels.GetPantsSuitLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryJoggingSuit(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensSportwear(), ItemLabels.GetItemCategory116Tok(), ItemLabels.GetJoggingSuitLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySwimwear(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensSportwear(), ItemLabels.GetItemCategory118Tok(), ItemLabels.GetSwimwearLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryLingeriBodice(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupWomensSportwear(), ItemLabels.GetItemCategory119Tok(), ItemLabels.GetLingeriBodiceLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryScarf(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensAccesories(), ItemLabels.GetItemCategory121Tok(), ItemLabels.GetScarfLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryBag(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensAccesories(), ItemLabels.GetItemCategory122Tok(), ItemLabels.GetBagLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryRing(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensAccesories(), ItemLabels.GetItemCategory123Tok(), ItemLabels.GetRingLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryWomensShoes(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateShoesDivision(), MainWaregroupModule.CreateMainWaregroupWomensShoe(), ItemLabels.GetItemCategory125Tok(), ItemLabels.GetWomensShoesLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryWomensSocks(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensSocks(), ItemLabels.GetItemCategory126Tok(), ItemLabels.GetWomensSocksLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryWomensTights(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensTights(), ItemLabels.GetItemCategory127Tok(), ItemLabels.GetWomensTightsLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryWomensKneeSocks(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensKneeSocks(), ItemLabels.GetItemCategory128Tok(), ItemLabels.GetWomensKneeSocksLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensShoes(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateShoesDivision(), MainWaregroupModule.CreateMainWaregroupMensShoes(), ItemLabels.GetItemCategory201Tok(), ItemLabels.GetMensShoesLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensShirt(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensShirt(), ItemLabels.GetItemCategory202Tok(), ItemLabels.GetShirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensPant(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensPant(), ItemLabels.GetItemCategory203Tok(), ItemLabels.GetPantLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensJeans(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJeans(), ItemLabels.GetItemCategory204Tok(), ItemLabels.GetJeansLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensJacket(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJacketCoat(), ItemLabels.GetItemCategory205Tok(), ItemLabels.GetJacketLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensPullover(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensKnitwear(), ItemLabels.GetItemCategory206Tok(), ItemLabels.GetPulloverLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensSweatshirt(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensKnitwear(), ItemLabels.GetItemCategory207Tok(), ItemLabels.GetSweatshirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensTShirt(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensKnitwear(), ItemLabels.GetItemCategory208Tok(), ItemLabels.GetShirtLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensBlouse(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJacketCoat(), ItemLabels.GetItemCategory209Tok(), ItemLabels.GetBlouseLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensVest(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJacketCoat(), ItemLabels.GetItemCategory210Tok(), ItemLabels.GetVestLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensJacketJacket(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJacketCoat(), ItemLabels.GetItemCategory211Tok(), ItemLabels.GetJacketJacketLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp2Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensSuit(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensSuit(), ItemLabels.GetItemCategory212Tok(), ItemLabels.GetSuitLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensCoat(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensJacketCoat(), ItemLabels.GetItemCategory214Tok(), ItemLabels.GetCoatLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensSocks(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupMensSocks(), ItemLabels.GetItemCategory220Tok(), ItemLabels.GetMensSocksLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMensKneeSocks(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupMensKneeSocks(), ItemLabels.GetItemCategory221Tok(), ItemLabels.GetMensKneeSocksLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryGlove(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupWomensAccesories(), ItemLabels.GetItemCategory222Tok(), ItemLabels.GetGloveLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryATC(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateShoesDivision(), MainWaregroupModule.CreateMainWaregroupMensShoes(), ItemLabels.GetItemCategory223Tok(), ItemLabels.GetATCTok(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySocks(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensUnderwear(), ItemLabels.GetItemCategory224Tok(), ItemLabels.GetSocksLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryRoadJackets(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupMensUnderwear(), ItemLabels.GetItemCategory225Tok(), ItemLabels.GetRoadJacketsLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySnowboards(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateHardwareDivision(), MainWaregroupModule.CreateMainWaregroupHardware(), ItemLabels.GetItemCategory226Tok(), ItemLabels.GetSnowboardsLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryNecktie(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupMensAccesories(), ItemLabels.GetItemCategory230Tok(), ItemLabels.GetNecktieLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryPocketSquare(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupMensAccesories(), ItemLabels.GetItemCategory235Tok(), ItemLabels.GetPocketSquareLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryHat(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupMensAccesories(), ItemLabels.GetItemCategory240Tok(), ItemLabels.GetHatLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryOptics(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateHardwareDivision(), MainWaregroupModule.CreateMainWaregroupHardware(), ItemLabels.GetItemCategory290Tok(), ItemLabels.GetOpticsLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryBabyFashion(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateApparelDivision(), MainWaregroupModule.CreateMainWaregroupBaby(), ItemLabels.GetItemCategory300Tok(), ItemLabels.GetBabyFashionLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryCareProducts(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateHardwareDivision(), MainWaregroupModule.CreateMainWaregroupHardware(), ItemLabels.GetItemCategory500Tok(), ItemLabels.GetCareProductsLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySalesRanges(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAssortmentsDivision(), MainWaregroupModule.CreateMainWaregroupAssortments(), ItemLabels.GetItemCategory600Tok(), ItemLabels.GetSalesRangesLbl(), LabelMgmt.GetSonstTok(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryBook(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateAccessoriesDivision(), MainWaregroupModule.CreateMainWaregroupBook(), ItemLabels.GetItemCategory700Tok(), ItemLabels.GetBookLbl(), LabelMgmt.GetHandelLbl(), LabelMgmt.GetInventoryPostingGrp1Tok(), LabelMgmt.GetEULbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryMetalButtons(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupButtons(), ItemLabels.GetItemCategory910Tok(), ItemLabels.GetMetalButtonsLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryPlasticButtons(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupButtons(), ItemLabels.GetItemCategory911Tok(), ItemLabels.GetPlasticButtonsLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySizeLabel(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupLabels(), ItemLabels.GetItemCategory915Tok(), ItemLabels.GetSizeLabelLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryCareLabel(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupLabels(), ItemLabels.GetItemCategory916Tok(), ItemLabels.GetCareLabelLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryRegularHangtag(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupHangtags(), ItemLabels.GetItemCategory918Tok(), ItemLabels.GetRegularHangtagLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryInfotag(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupHangtags(), ItemLabels.GetItemCategory919Tok(), ItemLabels.GetInfotagLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategorySewingThread(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupYarns(), ItemLabels.GetItemCategory922Tok(), ItemLabels.GetSewingThreadLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryDenimYarnExtraThick(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupYarns(), ItemLabels.GetItemCategory923Tok(), ItemLabels.GetDenimYarnExtraThickLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryElasticBandFlat(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupElasticBands(), ItemLabels.GetItemCategory924Tok(), ItemLabels.GetElasticBandFlatLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryNylonSpiralZipperNo3(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupZipper(), ItemLabels.GetItemCategory926Tok(), ItemLabels.GetNylonSpiralZipperNo3Lbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryFinelyWoven(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupOuterFabric(), ItemLabels.GetItemCategory931Tok(), ItemLabels.GetFinelyWovenLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryInfoZipperTag(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupZipper(), ItemLabels.GetItemCategory933Tok(), ItemLabels.GetInfoZipperTagLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryFleece(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupOuterFabric(), ItemLabels.GetItemCategory935Tok(), ItemLabels.GetFleeceLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryLining(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupOuterFabric(), ItemLabels.GetItemCategory936Tok(), ItemLabels.GetLiningLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    procedure CreateItemCategoryEmbroidery(): Code[20]
    begin
        Clear(ItemCategoryGlobal);
        CreateItemCategory(ItemCategoryGlobal, DivisionModule.CreateIngredientsDivision(), MainWaregroupModule.CreateMainWaregroupOuterFabric(), ItemLabels.GetItemCategory938Tok(), ItemLabels.GetEmbroideryLbl(), LabelMgmt.GetRohmatTok(), LabelMgmt.GetInventoryPostingGrp3Tok(), LabelMgmt.GetInlandLbl());
        exit(ItemCategoryGlobal.Code);
    end;

    internal procedure CreateItemCategory(var ItemCategory: Record "Item Category"; DivisionCode: Code[20]; MainWaregroupCode: Code[20]; ItemCategoryCode: Code[20]; ItemCategoryDescription: Text[100]; DefGenProdPostGrp: Code[20]; DefInvtPostGrp: Code[20]; DefVATBusPostGrp: Code[20])
    begin
        if ItemCategory.Get(ItemCategoryCode) then
            exit;
        ItemCategory.Init();
        ItemCategory.Validate(Code, ItemCategoryCode);
        ItemCategory.Validate(Description, ItemCategoryDescription);
        ItemCategory.Validate("BET FN Division", DivisionCode);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroupCode);
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", DefGenProdPostGrp);
        ItemCategory.Validate("BET FN Def Inventory Post Gr", DefInvtPostGrp);
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", DefVATBusPostGrp);
        ItemCategory.Insert(true);
    end;
}