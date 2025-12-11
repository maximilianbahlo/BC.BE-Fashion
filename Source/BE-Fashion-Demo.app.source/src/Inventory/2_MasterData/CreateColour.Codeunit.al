namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240962 "Create Colour"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Colour" = RIM,
        tabledata "BET FN Colours Assigned" = RI,
        tabledata "BET FN Statistic Colour" = RI;


    var
        BETFNColourGlobal: Record "BET FN Colour";
        BETFNStatisticColourGlobal: Record "BET FN Statistic Colour";
        BETFNColoursAssignedGlobal: Record "BET FN Colours Assigned";
        ColourModule: Codeunit "Inventory Label Colours";
        ItemModule: Codeunit "Create Fashion Item";



    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //CreateColours
        CreateWithoutColourInformation();
        CreateColourWhite();
        CreateColourYellow();
        CreateColourBeige();
        CreateColourLightGreen();
        CreateColourPeaGreen();
        CreateColourGreen();
        CreateColourTurquoise();
        CreateColourPink();
        CreateColourRed();
        CreateColourWineRed();
        CreateColourSkyBlue();
        CreateColourBlue();
        CreateColourNavy();
        CreateColourCocoa();
        CreateColourBrown();
        CreateColourGray();
        CreateColourAnthracite();
        CreateColourBlack();
        CreateColourBronze();
        CreateColourReed();
        CreateColourOlive();
        CreateColourCream();
        CreateColourCopper();
        CreateColourComplexion();
        CreateColourCognac();
        CreateColourLilac();
        CreateColourBahama();
        CreateColourAcapulco();
        CreateColourEspresso();
        CreateColourPlatinum();
        CreateColourGraphite();
        CreateColourCandy();
        CreateColourTerra();
        CreateColourOrange();
        CreateColourSand();
        CreateColourMocha();
        CreateColourCashmere();
        CreateColourNavySecond();
        CreateColourMustard();
        CreateColourDarkForest();
        CreateColourMellowFig();
        CreateColourBlueTeal();
        CreateColourSoftMustard();
        CreateColourBlackWhite();
        CreateColourStoned();
        CreateColourDarkStoned();
        CreateColourBleached();
        CreateColourUsed();
        CreateColourBlueBlack();
        CreateColourBlackStoned();
        CreateColourGold();
        CreateColourSilver();
        CreateColourBlueSecond();
        CreateColourDarkStone();
        CreateColourTwoZeroFiveSeven();
        CreateColourTwoZeroEightNine();
        CreateColourRedThird();
        CreateColourKhaki();
        CreateColourVantablack();
        //CreateStatisticColours
        CreateStatisticColourNoColour();
        CreateStatisticColourWhite();
        CreateStatisticColourGold();
        CreateStatisticColourOrange();
        CreateStatisticColourRed();
        CreateStatisticColourLilac();
        CreateStatisticColourBlue();
        CreateStatisticColourGreen();
        CreateStatisticColourBrown();
        CreateStatisticColourGray();
        CreateStatisticColourBeige();
        CreateStatisticColourBlack();
        //CreateColoursAssigned in FashionItems aufgerufen

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //Colours Extended
        CreateColourPetrol();
        CreateColourChampagne();
        CreateColourHay();
        CreateColourDarkBrown();
        CreateColourMerlot();
        CreateColourForest();
        CreateColourFigeroa();
        CreateColourTeal();
        CreateColourOriginal();
    end;

    //Create Colours

    procedure CreateWithoutColourInformation(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroZeroTok(), ColourModule.GetWithoutColorInformationLbl(), 255, 255, 255);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourWhite(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroOneTok(), ColourModule.GetWhiteLbl(), 255, 255, 255);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourYellow(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroTwoTok(), Format(ColourModule.GetYellowLbl()), 255, 255, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBeige(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroThreeTok(), Format(ColourModule.GetBeigeLbl()), 253, 210, 147);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourLightGreen(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroFourTok(), Format(ColourModule.GetLightGreenLbl()), 200, 230, 175);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourPeaGreen(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroFiveTok(), Format(ColourModule.GetPeaGreenLbl()), 210, 242, 178);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourGreen(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroSixTok(), Format(ColourModule.GetGreenLbl()), 0, 102, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourTurquoise(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroSevenTok(), Format(ColourModule.GetTurquoiseLbl()), 122, 172, 172);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourPink(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroEightTok(), Format(ColourModule.GetPinkLbl()), 255, 140, 198);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourRed(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroZeroNineTok(), Format(ColourModule.GetRedLbl()), 255, 0, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourWineRed(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneZeroTok(), Format(ColourModule.GetWineRedLbl()), 180, 22, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourSkyBlue(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneOneTok(), Format(ColourModule.GetSkyBlueLbl()), 217, 236, 255);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlue(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneTwoTok(), Format(ColourModule.GetBlueLbl()), 0, 0, 255);


        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourNavy(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneThreeTok(), Format(ColourModule.GetNavyLbl()), 0, 0, 76);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCocoa(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneFourTok(), Format(ColourModule.GetCocoaLbl()), 204, 121, 38);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBrown(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneFiveTok(), Format(ColourModule.GetBrownLbl()), 153, 83, 13);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourPetrol(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneSixTok(), Format(ColourModule.GetPetrolLbl()), 0, 128, 128);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourGray(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneSevenTok(), Format(ColourModule.GetGrayLbl()), 140, 140, 127);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourAnthracite(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneEightTok(), Format(ColourModule.GetAnthraciteLbl()), 64, 64, 51);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlack(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroOneNineTok(), Format(ColourModule.GetBlackLbl()), 0, 0, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourGold(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoZeroTok(), Format(ColourModule.GetGoldLbl()), 235, 228, 101);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourChampagne(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoOneTok(), Format(ColourModule.GetChampagneLbl()), 201, 166, 126);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBronze(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoTwoTok(), Format(ColourModule.GetBronzeLbl()), 255, 159, 64);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourReed(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoThreeTok(), Format(ColourModule.GetReedLbl()), 115, 178, 115);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourHay(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoFourTok(), Format(ColourModule.GetHayLbl()), 210, 242, 178);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourOlive(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoFiveTok(), Format(ColourModule.GetOliveLbl()), 76, 54, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCream(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoSixTok(), Format(ColourModule.GetCreamLbl()), 255, 251, 202);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCopper(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoSevenTok(), Format(ColourModule.GetCopperLbl()), 204, 96, 0);

        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourComplexion(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoEightTok(), Format(ColourModule.GetComplexionLbl()), 215, 191, 155);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCognac(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroTwoNineTok(), Format(ColourModule.GetCognacLbl()), 191, 86, 51);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourLilac(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeZeroTok(), Format(ColourModule.GetLilacLbl()), 70, 13, 127);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBahama(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeOneTok(), Format(ColourModule.GetBahamaLbl()), 167, 131, 71);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourAcapulco(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeTwoTok(), Format(ColourModule.GetAcapulcoLbl()), 112, 88, 44);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourEspresso(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeThreeTok(), Format(ColourModule.GetEspressoLbl()), 85, 79, 64);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourPlatinum(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeFourTok(), Format(ColourModule.GetPlatinumLbl()), 128, 128, 128);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourGraphite(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeFiveTok(), Format(ColourModule.GetGraphiteLbl()), 173, 168, 165);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCandy(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeSixTok(), Format(ColourModule.GetCandyLbl()), 189, 142, 117);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourTerra(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeSevenTok(), Format(ColourModule.GetTerraLbl()), 176, 57, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourOrange(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroThreeEightTok(), Format(ColourModule.GetOrangeLbl()), 255, 128, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourSand(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourOneTok(), Format(ColourModule.GetSandLbl()), 242, 233, 204);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourMocha(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourTwoTok(), Format(ColourModule.GetMochaLbl()), 75, 51, 35);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourCashmere(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourThreeTok(), Format(ColourModule.GetCashmereLbl()), 231, 222, 180);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourNavySecond(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourFourTok(), Format(ColourModule.GetNavySecondLbl()), 0, 0, 128);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourDarkBrown(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourFiveTok(), Format(ColourModule.GetDarkBrownLbl()), 128, 64, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourMerlot(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourSixTok(), Format(ColourModule.GetMerlotLbl()), 128, 0, 64);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourForest(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourSevenTok(), Format(ColourModule.GetForestLbl()), 0, 128, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourFigeroa(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourEightTok(), Format(ColourModule.GetFigeroaLbl()), 64, 0, 128);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourTeal(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFourNineTok(), Format(ColourModule.GetTealLbl()), 64, 128, 128);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourMustard(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFiveZeroTok(), Format(ColourModule.GetMustardLbl()), 0, 255, 255);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourDarkForest(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFiveOneTok(), Format(ColourModule.GetDarkForestLbl()), 127, 0, 255);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourMellowFig(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFiveTwoTok(), Format(ColourModule.GetMellowFigLbl()), 255, 0, 255);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlueTeal(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFiveThreeTok(), Format(ColourModule.GetBlueTealLbl()), 255, 0, 127);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourSoftMustard(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroFiveFourTok(), Format(ColourModule.GetSoftMustardLbl()), 230, 230, 250);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlackWhite(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetZeroNineFiveTok(), Format(ColourModule.GetBlackWhiteLbl()), 255, 127, 80);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourStoned(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroZeroTok(), Format(ColourModule.GetStonedLbl()), 255, 153, 51);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourDarkStoned(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroOneTok(), Format(ColourModule.GetDarkStonedLbl()), 255, 204, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBleached(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroTwoTok(), Format(ColourModule.GetBleachedLbl()), 204, 255, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourUsed(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroThreeTok(), Format(ColourModule.GetUsedLbl()), 0, 204, 102);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourOriginal(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroFourTok(), Format(ColourModule.GetOriginalLbl()), 0, 204, 255);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlueBlack(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroFiveTok(), Format(ColourModule.GetBlueBlackLbl()), 51, 51, 204);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlackStoned(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneZeroSixTok(), Format(ColourModule.GetBlackStonedLbl()), 153, 51, 204);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourSilver(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetOneOneOneTok(), Format(ColourModule.GetSilverLbl()), 217, 217, 204);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourBlueSecond(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetTwoZeroFiveFiveTok(), Format(ColourModule.GetBlueSecondLbl()), 0, 0, 200);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourDarkStone(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetTwoZeroFiveSixTok(), Format(ColourModule.GetDarkStoneLbl()), 100, 113, 140);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourTwoZeroFiveSeven(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetTwoZeroFiveSevenTok(), Format(ColourModule.GetEmptyLbl()), 0, 0, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourTwoZeroEightNine(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetTwoZeroEightNineTok(), Format(ColourModule.GetEmptySecondLbl()), 0, 0, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourRedThird(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetNineNineOneTok(), Format(ColourModule.GetRedThirdLbl()), 255, 0, 0);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourKhaki(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetNineNineTwoTok(), Format(ColourModule.GetKhakiLbl()), 91, 103, 24);
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateColourVantablack(): Code[35]
    begin
        Clear(BETFNColourGlobal);
        CreateColoursRGB(BETFNColourGlobal, ColourModule.GetK123Tok(), ColourModule.GetVantablackLbl(), 123, 123, 123);
        exit(BETFNColourGlobal.Code);
    end;

    //Create StatisticColours

    procedure CreateStatisticColourNoColour(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, Format(ColourModule.GetNoColourLbl()), Format(ColourModule.GetNoColourLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourWhite(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetZeroZeroTok(), Format(ColourModule.GetWhiteLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourGold(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetOneZeroTok(), Format(ColourModule.GetGoldLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourOrange(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetOneFiveTok(), Format(ColourModule.GetOrangeLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourRed(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetTwoZeroTok(), Format(ColourModule.GetRedLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourLilac(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetThreeZeroTok(), Format(ColourModule.GetLilacLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourBlue(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetFourZeroTok(), Format(ColourModule.GetBlueLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourGreen(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetFiveZeroTok(), Format(ColourModule.GetGreenLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourBrown(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetSixZeroTok(), Format(ColourModule.GetBrownLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourGray(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetSevenZeroTok(), Format(ColourModule.GetGrayLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourBeige(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetEightZeroTok(), Format(ColourModule.GetBeigeLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    procedure CreateStatisticColourBlack(): Code[10]
    begin
        Clear(BETFNColourGlobal);
        CreateStatisticColours(BETFNStatisticColourGlobal, ColourModule.GetNineZeroTok(), Format(ColourModule.GetBlackLbl()));
        exit(BETFNColourGlobal.Code);
    end;

    //Create Colour Assigned
    procedure CreateColoursAssignedtoPantsSlimRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        // 1x Item Code20 nx Colour Code35 
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsSlimRift(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsSlimRift(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsSlimRift(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantsPaninoRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), CreateColourTurquoise());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantPerfectSlimQuasar() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantPerfectSlimQuasar(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantPerfectSlimQuasar(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantPerfectSlimQuasar(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJeggingsSlimFitEnigma() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtSapporoCrest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBlackStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBleached());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBlueTeal());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourUsed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourBlueSecond());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSapporoCrest(), CreateColourEspresso());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtAlinaMirage() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtAlinaMirage(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtAlinaMirage(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColourAssignedtoSkirtPeggNebula() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourCocoa());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtPetraZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourBlueTeal());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourBlueSecond());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPetraZenith(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlousePeruVerve() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlousePeruVerve(), CreateColourGold());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlousePeggyNebula() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlousePeggyNebula(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantQuasar() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantQuasar(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantQuasar(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantQuasar(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCarolinePulse() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCarolinePulse(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantPosh() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantPosh(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJeansPantheon() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansPantheon(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoStretchJeansPulse() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCarolineStretchJeansPulse(), CreateColourDarkStone());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCarolineStretchJeansPulse(), CreateColourTwoZeroEightNine());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantBrendaPulse() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourCocoa());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourTerra());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantBrendaPulse(), CreateColourBlueBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJeansZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShortsBermudaCapriDream() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShortsBermudaCapriDream(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverZenaCouture() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverZenaCouture(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverTurinApparel() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverTurinApparel(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverTurinApparel(), CreateColourAcapulco());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverTurinApparel(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSweatshirtVortex() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateSweatshirtVortex(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtBasicRaiment() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtBasicRaiment(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtBasicRaiment(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtShirtNexus() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtShirtNexus(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtShirtNexus(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtShirtRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtShirtRift(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtLotOpal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtLotOpal(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourGold());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtZenith(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColourAssignedtoTestTshirtZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTestTshirtZenith(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTestTshirtZenith(), CreateColourGold());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLongtopRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLongtopRhapsody(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLongtopRhapsody(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLongtopRhapsody(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoVestRadiant() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVestRadiant(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVestRadiant(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoVestKopenhagenCrest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVestKopenhagenCrest(), CreateColourRedThird());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVestKopenhagenCrest(), CreateColourKhaki());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJacketNoir() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJacketNoir(), CreateColourCognac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlazerVortex() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerVortex(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlazerPeggyEpic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerPeggyEpic(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJacketFurEdgeOdyssey() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJacketFurEdgeOdyssey(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJacketFurEdgeOdyssey(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoIndoorBlazerPanache() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemIndoorBlazerPanache(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemIndoorBlazerPanache(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlazerSignoraStitch() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerSignoraStitch(), CreateColourRedThird());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerSignoraStitch(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerSignoraStitch(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoDressWithoutSleevesObsidian() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDressWithoutSleevesObsidian(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoDressWhimsy() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDressWhimsy(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDressWhimsy(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCostumeRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCostumeRift(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCostumeEpic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCostumeEpic(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSetPeggyNebula() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSetPeggyNebula(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCostumeEleganceMirage() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCostumeEleganceMirage(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWomensCoatEmber() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWomensCoatEmber(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWomensCoatEmber(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWomensCoatEmber(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSwimsuitOutdoor() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSwimsuitOutdoor(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSwimsuitRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSwimsuitRift(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSwimsuitRift(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSwimsuitRift(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBodyZest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBodyZest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWalkiePetal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWalkiePetal(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoClothSarahRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemClothSarahRift(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemClothSarahRift(), CreateColourOrange());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBagRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBagRhapsody(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBagRhapsody(), CreateColourBlueBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBagRhapsody(), CreateColourDarkStone());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBagRhapsody(), CreateColourCashmere());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoStableSilverRingElysium() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemStableSilverRingElysium(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoRingDream() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemRingDream(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemRingDream(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemRingDream(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemRingDream(), CreateColourBronze());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWomensShoesEleganceMirage() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWomensShoesEleganceMirage(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtPatternedMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtPatternedMytikas(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtPatternedMytikas(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtPatternedMytikas(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtPatternedMytikas(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtMytikas(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtMytikas(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtPatternedRetroMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtPatternedRetroMytikas(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtStretchMytikas(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtStretchMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtStretchMytikas(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtFinePatternMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtFinePatternMytikas(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtFinePatternMytikas(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPumpsStellars() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPumpsStellar(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPumpsStellar(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPumpsStellar(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoMensSuitSimonZephyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemMensSuitSimonZephyr(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverDidrickZeohyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverDidrickZeohyr(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoMensSuitFlintZephyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemMensSuitFlintZephyr(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCardiganDwayneZephyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCardiganDwayneZephyr(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtElvioZephyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtElvioZephyr(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtElvioZephyr(), CreateColourGraphite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtBlackLineBusinessZephyr() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseCarmenHarmonic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseCarmenHarmonic(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseCarmenHarmonic(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoMenRugbySocksVelour() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemMenRugbySocksVelour(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPocketSquareEon() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPocketSquareEon(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlackLeatherShoeCrystal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlackLeatherShoeCrystal(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoNecktieSlimMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemNecktieSlimMytikas(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemNecktieSlimMytikas(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtShirtMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtShirtMytikas(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtShirtMytikas(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtFinePatternParenMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtFinePatternParenMytikas(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtBlueCollarMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtBlueCollarMytikas(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtSuperSlimMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSuperSlimMytikas(), CreateColourBlackWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSoftSocksNova() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSoftSocksNova(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSoftSocksNova(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSoftSocksNova(), CreateColourSand());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSportQuarterNova() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSportQuarterNova(), CreateColourOrange());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSportQuarter3PairNova() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSportQuarter3PairNova(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSportSocksNova() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSportSocksNova(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoDressMerleMystique() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDressMerleMystique(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFootballShoeRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFootballShoeRhapsody(), CreateColourSilver());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTreckingShoeRadiant() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTreckingShoeRadiant(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTreckingShoeRadiant(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShoeBerndRadiant() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShoeBerndRadiant(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTwitchUnisexChroma() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTwitchUnisexChroma(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCowboybootChroma() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCowboybootChroma(), CreateColourCocoa());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeisureShoeNectar() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeisureShoeNectar(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtKouture() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtKouture(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantCipher() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantCipher(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFivePocketPantZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketPantZenith(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoDungareesEcho() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDungareesEcho(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoDunagreesMosaic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemDunagreesMosaic(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCargoBermudaInstyle() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCargoBermudaInstyle(), CreateColourBahama());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantZenith(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantZenith(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJeansVivid() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), CreateColourOlive());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), CreateColourDarkStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeeNevadalVanguard() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeNevadalVanguard(), CreateColourStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeNevadalVanguard(), CreateColourUsed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeePhoenixVanguard() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeePhoenixVanguard(), CreateColourStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeePhoenixVanguard(), CreateColourBleached());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeePhoenixVanguard(), CreateColourUsed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeePhoenixVanguard(), CreateColourBlueBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeeBrooklynVanguard() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeBrooklynVanguard(), CreateColourStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeBrooklynVanguard(), CreateColourBleached());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeBrooklynVanguard(), CreateColourUsed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeBrooklynVanguard(), CreateColourBlueBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeeArizonaVanguard() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeArizonaVanguard(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoLeeDallasVanguard() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeDallasVanguard(), CreateColourBlueBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemLeeDallasVanguard(), CreateColourTwoZeroFiveSeven());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFivePocketBermudaInstyle() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketBermudaInstyle(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFivePocketBermudaInstyle(), CreateColourOrange());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWorkJacketMosaic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWorkJacketMosaic(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWorkJacketMosaic2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWorkJacketMosaic2(), CreateColourSkyBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoVentyJacketTrendy() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVentyJacketTrendy(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverEthereal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverEthereal(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSweatshirtEthereal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSweatshirtEthereal(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTShirtRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtRhapsody(), CreateColourSand());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtRhapsody(), CreateColourMocha());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtRhapsody(), CreateColourTerra());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlousonRadiant() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlousonRadiant(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoVestOutdoor() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemVestOutdoor(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoWildbockJankerNexus() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemWildbockJankerNexus(), CreateColourCopper());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSaccoJankerWhimsy() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSaccoJankerWhimsy(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTegernseerHeTrachtenJacketEmber() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTegernseerHeTrachtenJacketEmber(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoElegantStripedSuitRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemElegantStripedSuitRift(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoClassicSuitRift() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemClassicSuitRift(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoMensSuitEthereal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemMensSuitEthereal(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCoatTheoDream() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCoatTheoDream(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCoatKurtDream() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCoatKurtDream(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHandShoeParisSynergy() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHandShoeParisSynergy(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHandShoeParisSynergy(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTieScarf() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTieScarf(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTieScarf(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSweatJacketEclat() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSweatJacketEclat(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkiJacketNouveau() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiJacketNouveau(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiJacketNouveau(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkiPantNouveau() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiPantNouveau(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiPantNouveau(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkiKombiNouveau() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiKombiNouveau(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkiKombiNouveau(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSlimFitJeansOrlandoOdysee() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), CreateColourDarkStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlazerStructuredKnitOdysee() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlazerStructuredKnitOdysee(), CreateColourSand());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith(), CreateColourComplexion());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtWithPrint() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtWithPrint(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtWithPrint(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtWithPrint(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtWithPrint(), CreateColourOrange());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtWithPrint(), CreateColourBlackWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtSpringZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringZenith(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringZenith(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtSpringZenith2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringZenith2(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringZenith2(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtRhapsody(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtRhapsody(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtRhapsody(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtRhapsody(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtSpringLIFOZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringLIFOZenith(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtSpringStandardZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtSpringStandardZenith(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseZenith2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith2(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseZenith3() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith3(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtModernFitKentMytikas() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtModernFitKentMytikas(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtModernFitKentMytikas(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtInstyle() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtInstyle(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtEthereal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtEthereal(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtEthereal(), CreateColourOlive());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHatStellar() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatStellar(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatStellar(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatStellar(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatStellar(), CreateColourDarkStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatStellar(), CreateColourBleached());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTopZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTopZenith(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTopZenith(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith2(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantDream() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantDream(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith3() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith3(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith4() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith4(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtDrapes() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtDrapes(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantsSpringZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsSpringZenith(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith5() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith5(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseZenith4() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith4(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseZenith4(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtCraze() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCraze(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverAutumnZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverAutumnZenith(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtShirtRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtShirtRhapsody(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith6() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith6(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseAutumnZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseAutumnZenith(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkaterSweatZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkaterSweatZenith(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSweaterlZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSweaterlZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantRhapsody(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtSummerZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), CreateColourCream());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith7() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith7(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith7(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith7(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtWinterZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), CreateColourGold());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), CreateColourOlive());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTShirtDenserPosh() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtDenserPosh(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtDenserPosh(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtDenserPosh(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTShirtJiveNebula() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtJiveNebula(), CreateColourPeaGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtJiveNebula(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTShirtJiveNebula(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtDrapes() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtDrapes(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtDrapes(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtDrapes(), CreateColourCocoa());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtDrapes(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHikingBootsWsCrimson() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHikingBootsWsCrimson(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHikingBootCrimson() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), CreateWithoutColourInformation());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoAllTerrainMerinoIndex4Crimson() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCertifiedFleeceStyle() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCertifiedFleeceStyle(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCertifiedFleeceStyle(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoNitroTeamEnchant() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemNitroTeamEnchant(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemNitroTeamEnchant(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoJoggingSuitXFitRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJoggingSuitXFitRhapsody(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemJoggingSuitXFitRhapsody(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtCraze3() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCraze3(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtCrest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCrest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCrest(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCrest(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCrest(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtCrest(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHatStellar2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatZenith(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatZenith(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatZenith(), CreateColourDarkStoned());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHatZenith(), CreateColourBleached());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemChesterPulloverZenith(), CreateColourBlueSecond());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemChesterPulloverZenith(), CreateColourDarkStone());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtPulse() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtPulse(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverLogoFrontZenith() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverLogoFrontZenith(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoOuterFabricD51963Crest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemOuterFabricD51963Crest(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemOuterFabricD51963Crest(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPremiumYarn30Crest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn30Crest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn30Crest(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn30Crest(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn30Crest(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPremiumYarn50Crest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn50Crest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn50Crest(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn50Crest(), CreateColourPink());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn50Crest(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn50Crest(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPremiumYarn75Crest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn75Crest(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn75Crest(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn75Crest(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn75Crest(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPremiumYarn75Crest(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZipperBandElastic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemZipperBandElastic(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemZipperBandElastic(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemZipperBandElastic(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSizelabelDetail() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSizelabelDetail(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCareLabel() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCareLabel(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoHangtag() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemHangtag(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZipperCrest() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemZipperCrest(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemZipperCrest(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCupBraPetal() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCupBraPetal(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCupBraPetal(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCupBraPetal(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCupBraPetal(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFrehUpVervo() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFrehUpVervo(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFrehUpVervo(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFrehUpVervo(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSatinLook20Vervo() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourGray());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourBahama());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourAcapulco());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourEspresso());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourPlatinum());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourGraphite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSatinLook20Vervo(), CreateColourCandy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFlyAndCare40Vervo() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourNavy());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourComplexion());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourGraphite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourMocha());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFlyAndCare40Vervo(), CreateColourCashmere());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoCountryClubVervo() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourBrown());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourMustard());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourDarkForest());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourMellowFig());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourBlueTeal());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemCountryClubVervo(), CreateColourSoftMustard());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoFinestCottonMerinoWoolVervo() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFinestCottonMerinoWoolVervo(), CreateColourAnthracite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFinestCottonMerinoWoolVervo(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemFinestCottonMerinoWoolVervo(), CreateColourNavySecond());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoShirtMytikas2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemShirtMytikas2(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverDrapes() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverDrapes(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPulloverDrapes2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPulloverDrapes2(), CreateColourRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoPantsWinterDrapes() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemPantsWinterDrapes(), CreateColourCream());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSweatshirtDrapes() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateSweatshirtDrapes(), CreateColourWineRed());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoBlouseThreads() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemBlouseThreads(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith8() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith8(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith9() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith9(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZenith10() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith10(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZenith11() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith11(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZenith12() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith12(), CreateColourGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith12(), CreateColourBlue());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith12(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoZenith13() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith13(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtDrapes2() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtDrapes2(), CreateColourLilac());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtZenith14() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith14(), CreateColourBlack());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoSkirtDrapes3() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemSkirtDrapes3(), CreateColourBeige());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtGreenLawRhapsody() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColoursAssignedtoTshirtClassic() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        ColourList: List of [Code[35]];
    begin
        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtClassic(), CreateColourWhite());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtClassic(), CreateColourYellow());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Clear(BETFNColoursAssignedGlobal);
        CreateColourAssigned(BETFNColoursAssignedGlobal, ItemModule.CreateItemTshirtClassic(), CreateColourLightGreen());
        ColourList.Add(BETFNColoursAssignedGlobal."Colour Code");

        Result.Add(BETFNColoursAssignedGlobal."Item No.", ColourList);
    end;

    procedure CreateColourAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; ItemNo: Code[20]; ColourCode: Code[35])
    begin
        if BETFNColoursAssigned.Get(ItemNo, ColourCode) then
            exit;
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", ItemNo);
        BETFNColoursAssigned.Validate("Colour Code", ColourCode);
        BETFNColoursAssigned.Insert(true);
    end;

    procedure CreateStatisticColours(var BETFNStatisticColour: Record "BET FN Statistic Colour"; ColourCode: Code[10]; ColourDescription: Text[30])
    begin
        if BETFNStatisticColour.Get(ColourCode) then
            exit;
        BETFNStatisticColour.Init();
        BETFNStatisticColour.Validate("Code", ColourCode);
        BETFNStatisticColour.Validate("Description", ColourDescription);
        BETFNStatisticColour.Insert();
    end;

    procedure CreateColoursRGB(var BETFNColour: Record "BET FN Colour"; ColourCode: Code[35]; ColourDescription: Text[50]; RGBValueRed: Integer; RGBValueGreen: Integer; RGBValueBlue: Integer)
    begin
        if BETFNColour.Get(ColourCode) then
            exit;
        BETFNColour.Init();
        BETFNColour.Validate("Code", ColourCode);
        BETFNColour.Validate("Description", ColourDescription);
        BETFNColour.Validate("RGB Value (Red)", RGBValueRed);
        BETFNColour.Validate("RGB Value (Green)", RGBValueGreen);
        BETFNColour.Validate("RGB Value (Blue)", RGBValueBlue);
        BETFNColour.Insert(true);
    end;
}
