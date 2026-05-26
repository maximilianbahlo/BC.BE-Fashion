namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240979 "Inventory Colour Labels"
{
    SingleInstance = true;
    Access = Internal;
    // --- Colour Variables ---
    var
        ZeroOneOneTok: Label '011', Locked = true, MaxLength = 10;
        ZeroZeroSixTok: Label '006', Locked = true, MaxLength = 10;
        ZeroZeroFiveTok: Label '005', Locked = true, MaxLength = 10;
        ZeroZeroFourTok: Label '004', Locked = true, MaxLength = 10;
        ZeroZeroThreeTok: Label '003', Locked = true, MaxLength = 10;
        ZeroZeroTwoTok: Label '002', Locked = true, MaxLength = 10;
        ZeroZeroOneTok: Label '001', Locked = true, MaxLength = 10;
        ZeroOneTwoTok: Label '012', Locked = true, MaxLength = 10;
        ZeroOneFiveTok: Label '015', Locked = true, MaxLength = 10;
        ZeroZeroNineTok: Label '009', Locked = true, MaxLength = 10;
        ZeroOneThreeTok: Label '013', Locked = true, MaxLength = 10;
        ZeroThreeEightTok: Label '038', Locked = true, MaxLength = 10;
        ZeroOneNineTok: Label '019', Locked = true, MaxLength = 10;
        ZeroZeroEightTok: Label '008', Locked = true, MaxLength = 10;
        ZeroOneEightTok: Label '018', Locked = true, MaxLength = 10;
        ZeroTwoZeroTok: Label '020', Locked = true, MaxLength = 10;
        NineNineOneTok: Label '990', Locked = true, MaxLength = 10;
        NineNineTwoTok: Label '992', Locked = true, MaxLength = 10;
        ZeroOneSevenTok: Label '017', Locked = true, MaxLength = 35;
        ZeroOneZeroTok: Label '010', Locked = true, MaxLength = 35;
        ZeroFiveThreeTok: Label '053', Locked = true, MaxLength = 35;
        OneFiveTok: Label '15', Locked = true, MaxLength = 10;
        OneOneOneTok: Label '111', Locked = true, MaxLength = 10;
        OneZeroFiveTok: Label '105', Locked = true, MaxLength = 10;
        OneZeroFourTok: Label '104', Locked = true, MaxLength = 10;
        OneZeroOneTok: Label '101', Locked = true, MaxLength = 10;
        OneZeroSixTok: Label '106', Locked = true, MaxLength = 10;
        OneZeroThreeTok: Label '103', Locked = true, MaxLength = 10;
        OneZeroTwoTok: Label '102', Locked = true, MaxLength = 10;
        OneZeroZeroTok: Label '100', Locked = true, MaxLength = 10;
        K123Tok: Label 'K123', Locked = true, MaxLength = 35;
        SixZeroTok: Label '60', Locked = true, MaxLength = 10;
        TwoZeroFiveFiveTok: Label '2055', Locked = true, MaxLength = 35;
        ZeroOneFourTok: Label '014', Locked = true, MaxLength = 35;
        TwoZeroFiveSixTok: Label '2056', Locked = true, MaxLength = 35;
        TwoZeroEightNineTok: Label '2089', Locked = true, MaxLength = 35;
        ZeroThreeSevenTok: Label '037', Locked = true, MaxLength = 35;
        ZeroThreeTwoTok: Label '032', Locked = true, MaxLength = 35;
        ZeroTwoNineTok: Label '029', Locked = true, MaxLength = 35;
        ZeroZeroZeroTok: Label '000', Locked = true, MaxLength = 35;
        ZeroFourThreeTok: Label '043', Locked = true, MaxLength = 35;
        ZeroTwoTwoTok: Label '022', Locked = true, MaxLength = 35;
        ZeroThreeZeroTok: Label '030', Locked = true, MaxLength = 10;
        ZeroThreeFiveTok: Label '035', Locked = true, MaxLength = 35;
        ZeroNineFiveTok: Label '095', Locked = true, MaxLength = 35;
        ZeroFourOneTok: Label '041', Locked = true, MaxLength = 35;
        ZeroThreeOneTok: Label '031', Locked = true, MaxLength = 35;
        ZeroTwoFiveTok: Label '025', Locked = true, MaxLength = 35;
        TwoZeroFiveSevenTok: Label '2057', Locked = true, MaxLength = 35;
        ZeroFourTwoTok: Label '042', Locked = true, MaxLength = 35;
        ZeroTwoSevenTok: Label '027', Locked = true, MaxLength = 35;
        ZeroTwoEightTok: Label '028', Locked = true, MaxLength = 35;
        ZeroTwoSixTok: Label '026', Locked = true, MaxLength = 35;
        ZeroThreeThreeTok: Label '033', Locked = true, MaxLength = 35;
        ZeroThreeFourTok: Label '034', Locked = true, MaxLength = 35;
        ZeroThreeSixTok: Label '036', Locked = true, MaxLength = 35;
        ZeroFiveZeroTok: Label '050', Locked = true, MaxLength = 10;
        ZeroFiveOneTok: Label '051', Locked = true, MaxLength = 35;
        ZeroFiveTwoTok: Label '052', Locked = true, MaxLength = 35;
        ZeroFourFourTok: Label '044', Locked = true, MaxLength = 35;
        ZeroFiveFourTok: Label '054', Locked = true, MaxLength = 35;
        ZeroZeroSevenTok: Label '007', Locked = true, MaxLength = 35;
        ZeroOneSixTok: Label '016', Locked = true, MaxLength = 35;
        ZeroTwoOneTok: Label '021', Locked = true, MaxLength = 35;
        ZeroFourFiveTok: Label '045', Locked = true, MaxLength = 35;
        ZeroFourSixTok: Label '046', Locked = true, MaxLength = 35;
        ZeroFourSevenTok: Label '047', Locked = true, MaxLength = 35;
        ZeroFourEightTok: Label '048', Locked = true, MaxLength = 35;
        ZeroFourNineTok: Label '049', Locked = true, MaxLength = 35;
        ZeroTwoThreeTok: Label '023', Locked = true, MaxLength = 35;
        ZeroTwoFourTok: Label '024', Locked = true, MaxLength = 35;

        //Colour Descriptions
        NoColourLbl: Label 'NOCOLOUR', MaxLength = 30;
        WithoutColorInformationLbl: Label 'without color information', MaxLength = 50;
        BlackLbl: Label 'Black', MaxLength = 30;
        BlueLbl: Label 'Blue', MaxLength = 30;
        BrownLbl: Label 'Brown', MaxLength = 30;
        GrayLbl: Label 'Gray', MaxLength = 30;
        GreenLbl: Label 'Green', MaxLength = 30;
        LilacLbl: Label 'Lilac', MaxLength = 30;
        NavyLbl: Label 'Navy', MaxLength = 30;
        OrangeLbl: Label 'orange', MaxLength = 30;
        PinkLbl: Label 'Pink', MaxLength = 30;
        RedLbl: Label 'Red', MaxLength = 30;
        TurquoiseLbl: Label 'Turquoise', MaxLength = 30;
        WhiteLbl: Label 'White', MaxLength = 30;
        YellowLbl: Label 'Yellow', MaxLength = 30;

        // --- Extended Colours (migrated from facade) ---
        BeigeLbl: Label 'Beige', MaxLength = 30;
        GoldLbl: Label 'Gold', MaxLength = 30;
        AnthraciteLbl: Label 'Anthracite', MaxLength = 30;
        ChampagneLbl: Label 'Champagne', MaxLength = 30;
        BronzeLbl: Label 'Bronze', MaxLength = 30;
        ReedLbl: Label 'Reed', MaxLength = 30;
        HayLbl: Label 'Hay', MaxLength = 30;
        OliveLbl: Label 'Olive', MaxLength = 30;
        CreamLbl: Label 'Cream', MaxLength = 30;
        CopperLbl: Label 'Copper', MaxLength = 30;
        ComplexionLbl: Label 'Complexion', MaxLength = 30;
        CognacLbl: Label 'Cognac', MaxLength = 30;
        BahamaLbl: Label 'Bahama', MaxLength = 30;
        AcapulcoLbl: Label 'Acapulco', MaxLength = 30;
        EspressoLbl: Label 'Espresso', MaxLength = 30;
        PlatinumLbl: Label 'Platinum', MaxLength = 30;
        GraphiteLbl: Label 'Graphite', MaxLength = 30;
        CandyLbl: Label 'Candy', MaxLength = 30;
        TerraLbl: Label 'Terra', MaxLength = 30;
        SandLbl: Label 'Sand', MaxLength = 30;
        MochaLbl: Label 'Mocha', MaxLength = 30;
        CashmereLbl: Label 'Cashmere', MaxLength = 30;
        NavySecondLbl: Label 'Navy', MaxLength = 30;
        BlueSecondLbl: Label 'Blue', MaxLength = 30;
        RedThirdLbl: Label 'Red', MaxLength = 30;
        PeaGreenLbl: Label 'Pea Green', MaxLength = 30;
        LightGreenLbl: Label 'Light Green', MaxLength = 30;
        WineRedLbl: Label 'Wine Red', MaxLength = 30;
        SkyBlueLbl: Label 'Sky Blue', MaxLength = 30;
        CocoaLbl: Label 'Cocoa', MaxLength = 30;
        PetrolLbl: Label 'Petrol', MaxLength = 30;
        DarkBrownLbl: Label 'Dark Brown', MaxLength = 30;
        MerlotLbl: Label 'Merlot', MaxLength = 30;
        ForestLbl: Label 'Forest', MaxLength = 30;
        FigeroaLbl: Label 'Figeroa', MaxLength = 30;
        TealLbl: Label 'Teal', MaxLength = 30;
        MustardLbl: Label 'Mustard', MaxLength = 30;
        DarkForestLbl: Label 'Dark Forest', MaxLength = 30;
        MellowFigLbl: Label 'Mellow Fig', MaxLength = 30;
        BlueTealLbl: Label 'Blue Teal', MaxLength = 30;
        SoftMustardLbl: Label 'Soft Mustard', MaxLength = 30;
        BlackWhiteLbl: Label 'Black/White', MaxLength = 30;
        StonedLbl: Label 'Stoned', MaxLength = 30;
        DarkStonedLbl: Label 'Dark Stoned', MaxLength = 30;
        BleachedLbl: Label 'Bleached', MaxLength = 30;
        UsedLbl: Label 'Used', MaxLength = 30;
        OriginalLbl: Label 'Original', MaxLength = 30;
        BlueBlackLbl: Label 'Blue Black', MaxLength = 30;
        BlackStonedLbl: Label 'Black Stoned', MaxLength = 30;
        SilverLbl: Label 'Silver', MaxLength = 30;
        DarkStoneLbl: Label 'Dark Stone', MaxLength = 30;
        KhakiLbl: Label 'Khaki', MaxLength = 30;
        EmptyLbl: Label 'Empty', MaxLength = 30;
        EmptySecondLbl: Label 'Empty Second', MaxLength = 50;
        VantablackLbl: Label 'Vantablack', MaxLength = 30;

        //Statistic Colour Codes
        ZeroZeroTok: Label '00', Locked = true, MaxLength = 10;
        OneZeroTok: Label '10', Locked = true, MaxLength = 10;
        TwoZeroTok: Label '20', Locked = true, MaxLength = 10;
        ThreeZeroTok: Label '30', Locked = true, MaxLength = 10;
        FourZeroTok: Label '40', Locked = true, MaxLength = 10;
        FiveZeroTok: Label '50', Locked = true, MaxLength = 10;
        SevenZeroTok: Label '70', Locked = true, MaxLength = 10;
        EightZeroTok: Label '80', Locked = true, MaxLength = 10;
        NineZeroTok: Label '90', Locked = true, MaxLength = 10;


    // --- Colour Getters ---
    procedure GetZeroTwoThreeTok(): Code[35]
    begin
        exit(ZeroTwoThreeTok);
    end;

    procedure GetZeroTwoFourTok(): Code[35]
    begin
        exit(ZeroTwoFourTok);
    end;

    procedure GetZeroZeroSevenTok(): Code[35]
    begin
        exit(ZeroZeroSevenTok);
    end;

    procedure GetZeroOneSixTok(): Code[35]
    begin
        exit(ZeroOneSixTok);
    end;

    procedure GetZeroTwoOneTok(): Code[35]
    begin
        exit(ZeroTwoOneTok);
    end;

    procedure GetZeroFourFiveTok(): Code[35]
    begin
        exit(ZeroFourFiveTok);
    end;

    procedure GetZeroFourSixTok(): Code[35]
    begin
        exit(ZeroFourSixTok);
    end;

    procedure GetZeroFourSevenTok(): Code[35]
    begin
        exit(ZeroFourSevenTok);
    end;

    procedure GetZeroFourEightTok(): Code[35]
    begin
        exit(ZeroFourEightTok);
    end;

    procedure GetZeroFourNineTok(): Code[35]
    begin
        exit(ZeroFourNineTok);
    end;

    procedure GetNoColourLbl(): Text[30]
    begin
        exit(NoColourLbl);
    end;

    procedure GetZeroZeroTok(): Code[10]
    begin
        exit(ZeroZeroTok);
    end;

    procedure GetOneZeroTok(): Code[10]
    begin
        exit(OneZeroTok);
    end;

    procedure GetTwoZeroTok(): Code[10]
    begin
        exit(TwoZeroTok);
    end;

    procedure GetThreeZeroTok(): Code[10]
    begin
        exit(ThreeZeroTok);
    end;

    procedure GetFourZeroTok(): Code[10]
    begin
        exit(FourZeroTok);
    end;

    procedure GetFiveZeroTok(): Code[10]
    begin
        exit(FiveZeroTok);
    end;

    procedure GetSevenZeroTok(): Code[10]
    begin
        exit(SevenZeroTok);
    end;

    procedure GetEightZeroTok(): Code[10]
    begin
        exit(EightZeroTok);
    end;

    procedure GetZeroFiveFourTok(): Code[35]
    begin
        exit(ZeroFiveFourTok);
    end;

    procedure GetZeroFiveZeroTok(): Code[35]
    begin
        exit(ZeroFiveZeroTok);
    end;

    procedure GetZeroFiveOneTok(): Code[35]
    begin
        exit(ZeroFiveOneTok);
    end;

    procedure GetZeroFiveTwoTok(): Code[35]
    begin
        exit(ZeroFiveTwoTok);
    end;

    procedure GetZeroFourFourTok(): Code[35]
    begin
        exit(ZeroFourFourTok);
    end;

    procedure GetZeroTwoSixTok(): Code[35]
    begin
        exit(ZeroTwoSixTok);
    end;

    procedure GetZeroThreeFourTok(): Code[35]
    begin
        exit(ZeroThreeFourTok);
    end;

    procedure GetZeroThreeSixTok(): Code[35]
    begin
        exit(ZeroThreeSixTok);
    end;

    procedure GetZeroThreeThreeTok(): Code[35]
    begin
        exit(ZeroThreeThreeTok);
    end;

    procedure GetTwoZeroFiveSevenTok(): Code[35]
    begin
        exit(TwoZeroFiveSevenTok);
    end;

    procedure GetZeroFourTwoTok(): Code[35]
    begin
        exit(ZeroFourTwoTok);
    end;

    procedure GetZeroTwoSevenTok(): Code[35]
    begin
        exit(ZeroTwoSevenTok);
    end;

    procedure GetZeroTwoEightTok(): Code[35]
    begin
        exit(ZeroTwoEightTok);
    end;

    procedure GetZeroFourOneTok(): Code[35]
    begin
        exit(ZeroFourOneTok);
    end;

    procedure GetZeroThreeOneTok(): Code[35]
    begin
        exit(ZeroThreeOneTok);
    end;

    procedure GetZeroTwoFiveTok(): Code[35]
    begin
        exit(ZeroTwoFiveTok);
    end;

    procedure GetZeroNineFiveTok(): Code[35]
    begin
        exit(ZeroNineFiveTok);
    end;

    procedure GetZeroTwoTwoTok(): Code[35]
    begin
        exit(ZeroTwoTwoTok);
    end;

    procedure GetZeroThreeZeroTok(): Code[35]
    begin
        exit(ZeroThreeZeroTok);
    end;

    procedure GetZeroThreeFiveTok(): Code[35]
    begin
        exit(ZeroThreeFiveTok);
    end;

    procedure GetZeroFourThreeTok(): Code[35]
    begin
        exit(ZeroFourThreeTok);
    end;

    procedure GetZeroTwoNineTok(): Code[35]
    begin
        exit(ZeroTwoNineTok);
    end;

    procedure GetZeroZeroZeroTok(): Code[35]
    begin
        exit(ZeroZeroZeroTok);
    end;

    procedure GetTwoZeroFiveFiveTok(): Code[35]
    begin
        exit(TwoZeroFiveFiveTok);
    end;

    procedure GetZeroOneFourTok(): Code[35]
    begin
        exit(ZeroOneFourTok);
    end;

    procedure GetTwoZeroFiveSixTok(): Code[35]
    begin
        exit(TwoZeroFiveSixTok);
    end;

    procedure GetTwoZeroEightNineTok(): Code[35]
    begin
        exit(TwoZeroEightNineTok);
    end;

    procedure GetZeroThreeSevenTok(): Code[35]
    begin
        exit(ZeroThreeSevenTok);
    end;

    procedure GetZeroThreeTwoTok(): Code[35]
    begin
        exit(ZeroThreeTwoTok);
    end;

    procedure GetZeroOneSevenTok(): Code[35]
    begin
        exit(ZeroOneSevenTok);
    end;

    procedure GetZeroOneZeroTok(): Code[35]
    begin
        exit(ZeroOneZeroTok);
    end;

    procedure GetZeroFiveThreeTok(): Code[35]
    begin
        exit(ZeroFiveThreeTok);
    end;

    procedure GetBlackLbl(): Text[30]
    begin
        exit(BlackLbl);
    end;

    procedure GetBlueLbl(): Text[30]
    begin
        exit(BlueLbl);
    end;

    procedure GetBrownLbl(): Text[30]
    begin
        exit(BrownLbl);
    end;

    procedure GetGrayLbl(): Text[30]
    begin
        exit(GrayLbl);
    end;

    procedure GetGreenLbl(): Text[30]
    begin
        exit(GreenLbl);
    end;

    procedure GetLilacLbl(): Text[30]
    begin
        exit(LilacLbl);
    end;

    procedure GetNavyLbl(): Text[30]
    begin
        exit(NavyLbl);
    end;

    procedure GetOrangeLbl(): Text[30]
    begin
        exit(OrangeLbl);
    end;

    procedure GetPinkLbl(): Text[30]
    begin
        exit(PinkLbl);
    end;

    procedure GetRedLbl(): Text[30]
    begin
        exit(RedLbl);
    end;

    procedure GetTurquoiseLbl(): Text[30]
    begin
        exit(TurquoiseLbl);
    end;

    procedure GetWhiteLbl(): Text[30]
    begin
        exit(WhiteLbl);
    end;

    procedure GetYellowLbl(): Text[30]
    begin
        exit(YellowLbl);
    end;

    // --- Extended Colour Getters ---

    procedure GetBeigeLbl(): Text[30]
    begin
        exit(BeigeLbl);
    end;

    procedure GetGoldLbl(): Text[30]
    begin
        exit(GoldLbl);
    end;

    procedure GetAnthraciteLbl(): Text[30]
    begin
        exit(AnthraciteLbl);
    end;

    procedure GetChampagneLbl(): Text[30]
    begin
        exit(ChampagneLbl);
    end;

    procedure GetBronzeLbl(): Text[30]
    begin
        exit(BronzeLbl);
    end;

    procedure GetReedLbl(): Text[30]
    begin
        exit(ReedLbl);
    end;

    procedure GetHayLbl(): Text[30]
    begin
        exit(HayLbl);
    end;

    procedure GetOliveLbl(): Text[30]
    begin
        exit(OliveLbl);
    end;

    procedure GetCreamLbl(): Text[30]
    begin
        exit(CreamLbl);
    end;

    procedure GetCopperLbl(): Text[30]
    begin
        exit(CopperLbl);
    end;

    procedure GetComplexionLbl(): Text[30]
    begin
        exit(ComplexionLbl);
    end;

    procedure GetCognacLbl(): Text[30]
    begin
        exit(CognacLbl);
    end;

    procedure GetBahamaLbl(): Text[30]
    begin
        exit(BahamaLbl);
    end;

    procedure GetAcapulcoLbl(): Text[30]
    begin
        exit(AcapulcoLbl);
    end;

    procedure GetEspressoLbl(): Text[30]
    begin
        exit(EspressoLbl);
    end;

    procedure GetPlatinumLbl(): Text[30]
    begin
        exit(PlatinumLbl);
    end;

    procedure GetGraphiteLbl(): Text[30]
    begin
        exit(GraphiteLbl);
    end;

    procedure GetCandyLbl(): Text[30]
    begin
        exit(CandyLbl);
    end;

    procedure GetTerraLbl(): Text[30]
    begin
        exit(TerraLbl);
    end;

    procedure GetSandLbl(): Text[30]
    begin
        exit(SandLbl);
    end;

    procedure GetMochaLbl(): Text[30]
    begin
        exit(MochaLbl);
    end;

    procedure GetCashmereLbl(): Text[30]
    begin
        exit(CashmereLbl);
    end;

    procedure GetNavySecondLbl(): Text[30]
    begin
        exit(NavySecondLbl);
    end;

    procedure GetBlueSecondLbl(): Text[30]
    begin
        exit(BlueSecondLbl);
    end;

    procedure GetRedThirdLbl(): Text[30]
    begin
        exit(RedThirdLbl);
    end;

    procedure GetWithoutColorInformationLbl(): Text[50]
    begin
        exit(WithoutColorInformationLbl);
    end;

    procedure GetPeaGreenLbl(): Text[30]
    begin
        exit(PeaGreenLbl);
    end;

    procedure GetLightGreenLbl(): Text[30]
    begin
        exit(LightGreenLbl);
    end;

    procedure GetWineRedLbl(): Text[30]
    begin
        exit(WineRedLbl);
    end;

    procedure GetSkyBlueLbl(): Text[30]
    begin
        exit(SkyBlueLbl);
    end;

    procedure GetCocoaLbl(): Text[30]
    begin
        exit(CocoaLbl);
    end;

    procedure GetPetrolLbl(): Text[30]
    begin
        exit(PetrolLbl);
    end;

    // Finish / Special Colour Getters
    procedure GetDarkBrownLbl(): Text[30]
    begin
        exit(DarkBrownLbl);
    end;

    procedure GetMerlotLbl(): Text[30]
    begin
        exit(MerlotLbl);
    end;

    procedure GetForestLbl(): Text[30]
    begin
        exit(ForestLbl);
    end;

    procedure GetFigeroaLbl(): Text[30]
    begin
        exit(FigeroaLbl);
    end;

    procedure GetTealLbl(): Text[30]
    begin
        exit(TealLbl);
    end;

    procedure GetMustardLbl(): Text[30]
    begin
        exit(MustardLbl);
    end;

    procedure GetDarkForestLbl(): Text[30]
    begin
        exit(DarkForestLbl);
    end;

    procedure GetMellowFigLbl(): Text[30]
    begin
        exit(MellowFigLbl);
    end;

    procedure GetBlueTealLbl(): Text[30]
    begin
        exit(BlueTealLbl);
    end;

    procedure GetSoftMustardLbl(): Text[30]
    begin
        exit(SoftMustardLbl);
    end;

    procedure GetBlackWhiteLbl(): Text[30]
    begin
        exit(BlackWhiteLbl);
    end;

    procedure GetStonedLbl(): Text[30]
    begin
        exit(StonedLbl);
    end;

    procedure GetDarkStonedLbl(): Text[30]
    begin
        exit(DarkStonedLbl);
    end;

    procedure GetBleachedLbl(): Text[30]
    begin
        exit(BleachedLbl);
    end;

    procedure GetUsedLbl(): Text[30]
    begin
        exit(UsedLbl);
    end;

    procedure GetOriginalLbl(): Text[30]
    begin
        exit(OriginalLbl);
    end;

    procedure GetBlueBlackLbl(): Text[30]
    begin
        exit(BlueBlackLbl);
    end;

    procedure GetBlackStonedLbl(): Text[30]
    begin
        exit(BlackStonedLbl);
    end;

    procedure GetSilverLbl(): Text[30]
    begin
        exit(SilverLbl);
    end;

    procedure GetDarkStoneLbl(): Text[30]
    begin
        exit(DarkStoneLbl);
    end;

    procedure GetKhakiLbl(): Text[30]
    begin
        exit(KhakiLbl);
    end;

    procedure GetEmptyLbl(): Text[30]
    begin
        exit(EmptyLbl);
    end;

    procedure GetEmptySecondLbl(): Text[50]
    begin
        exit(EmptySecondLbl);
    end;

    // --- Auto-generated Getter Methods for Unused Variables ---

    procedure GetNineNineOneTok(): Code[10]
    begin
        exit(NineNineOneTok);
    end;

    procedure GetNineNineTwoTok(): Code[10]
    begin
        exit(NineNineTwoTok);
    end;

    procedure GetNineZeroTok(): Code[10]
    begin
        exit(NineZeroTok);
    end;

    procedure GetZeroZeroSixTok(): Code[10]
    begin
        exit(ZeroZeroSixTok);
    end;

    procedure GetZeroZeroFiveTok(): Code[10]
    begin
        exit(ZeroZeroFiveTok);
    end;

    procedure GetZeroZeroFourTok(): Code[10]
    begin
        exit(ZeroZeroFourTok);
    end;

    procedure GetZeroZeroThreeTok(): Code[10]
    begin
        exit(ZeroZeroThreeTok);
    end;

    procedure GetZeroZeroTwoTok(): Code[10]
    begin
        exit(ZeroZeroTwoTok);
    end;

    procedure GetZeroZeroOneTok(): Code[10]
    begin
        exit(ZeroZeroOneTok);
    end;

    procedure GetZeroOneTwoTok(): Code[10]
    begin
        exit(ZeroOneTwoTok);
    end;

    procedure GetZeroOneFiveTok(): Code[10]
    begin
        exit(ZeroOneFiveTok);
    end;

    procedure GetZeroZeroNineTok(): Code[10]
    begin
        exit(ZeroZeroNineTok);
    end;

    procedure GetZeroOneThreeTok(): Code[10]
    begin
        exit(ZeroOneThreeTok);
    end;

    procedure GetZeroThreeEightTok(): Code[10]
    begin
        exit(ZeroThreeEightTok);
    end;

    procedure GetZeroOneNineTok(): Code[10]
    begin
        exit(ZeroOneNineTok);
    end;

    procedure GetZeroZeroEightTok(): Code[10]
    begin
        exit(ZeroZeroEightTok);
    end;

    procedure GetZeroOneEightTok(): Code[10]
    begin
        exit(ZeroOneEightTok);
    end;

    procedure GetZeroTwoZeroTok(): Code[10]
    begin
        exit(ZeroTwoZeroTok);
    end;

    procedure GetZeroOneOneTok(): Code[10]
    begin
        exit(ZeroOneOneTok);
    end;

    procedure GetOneFiveTok(): Code[10]
    begin
        exit(OneFiveTok);
    end;

    procedure GetOneOneOneTok(): Code[10]
    begin
        exit(OneOneOneTok);
    end;

    procedure GetOneZeroFiveTok(): Code[10]
    begin
        exit(OneZeroFiveTok);
    end;

    procedure GetOneZeroFourTok(): Code[10]
    begin
        exit(OneZeroFourTok);
    end;

    procedure GetOneZeroOneTok(): Code[10]
    begin
        exit(OneZeroOneTok);
    end;

    procedure GetOneZeroSixTok(): Code[10]
    begin
        exit(OneZeroSixTok);
    end;

    procedure GetOneZeroThreeTok(): Code[10]
    begin
        exit(OneZeroThreeTok);
    end;

    procedure GetOneZeroTwoTok(): Code[10]
    begin
        exit(OneZeroTwoTok);
    end;

    procedure GetOneZeroZeroTok(): Code[10]
    begin
        exit(OneZeroZeroTok);
    end;

    procedure GetK123Tok(): Code[35]
    begin
        exit(K123Tok);
    end;

    procedure GetVantablackLbl(): Text[50]
    begin
        exit(VantablackLbl);
    end;

    procedure GetSixZeroTok(): Code[10]
    begin
        exit(SixZeroTok);
    end;
}


