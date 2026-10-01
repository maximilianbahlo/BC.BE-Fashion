namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5241268 "All Address Labels"
{
    Access = Internal;

    var

        // === Cities ===
        BerlinLbl: Label 'Berlin', MaxLength = 30;
        ChennaiLbl: Label 'Chennai', MaxLength = 100;
        ChittagongLbl: Label 'Chittagong', MaxLength = 100;
        CityBerlinLbl: Label 'Berlin', MaxLength = 30;
        CityChennaiLbl: Label 'Chennai', MaxLength = 30;
        CityDresdenLbl: Label 'Dresden', MaxLength = 30;
        CityFrankfurtLbl: Label 'Frankfurt', MaxLength = 30;
        CityHalleLbl: Label 'Halle', MaxLength = 30;
        CityHamburgLbl: Label 'Hamburg', MaxLength = 30;
        CityIstanbulLbl: Label 'Istanbul', MaxLength = 30;
        CityLeipzigLbl: Label 'Leipzig', MaxLength = 30;
        CityShanghaiLbl: Label 'Shanghai', MaxLength = 30;
        CityStuttgartLbl: Label 'Stuttgart', MaxLength = 30;
        DarmstadtLbl: Label 'Darmstadt', MaxLength = 30;
        DresdenLbl: Label 'Dresden', MaxLength = 30;
        DubaiLbl: Label 'Dubai', MaxLength = 100;
        HamburgLbl: Label 'Hamburg', MaxLength = 100;
        HeidelbergLbl: Label 'Heidelberg', MaxLength = 30;
        HongKongLbl: Label 'HongKong', MaxLength = 100;
        IstanbulLbl: Label 'Istanbul', MaxLength = 100;
        KolnLbl: Label 'Koln', MaxLength = 30;
        LeipzigLbl: Label 'Leipzig', MaxLength = 30;
        MunichLbl: Label 'Munich', MaxLength = 30;  //City München
        MunsterLbl: Label 'Munster', MaxLength = 30;
        NingboLbl: Label 'Ningbo', MaxLength = 100;
        OldenburgLbl: Label 'Oldenburg', MaxLength = 30;
        RotterdamLbl: Label 'Rotterdam', MaxLength = 100;
        ShanghaiLbl: Label 'Shanghai', MaxLength = 100;
        StuttgartLbl: Label 'Stuttgart', MaxLength = 30;
        ViennaLbl: Label 'Vienna', MaxLength = 30;

        // === Entry/Exit Point Cities ===
        AbuDhabiLbl: Label 'Abu Dhabi', MaxLength = 100;
        AlexandriaLbl: Label 'Alexandria', MaxLength = 100;
        AlgecirasLbl: Label 'Algeciras', MaxLength = 100;
        AntwerpLbl: Label 'Antwerp', MaxLength = 100;
        AqabaLbl: Label 'Aqaba', MaxLength = 100;
        AucklandLbl: Label 'Auckland', MaxLength = 100;
        BahrainLbl: Label 'Bahrain', MaxLength = 100;
        BalboaLbl: Label 'Balboa', MaxLength = 100;
        BangkokLbl: Label 'Bangkok', MaxLength = 100;
        BarcelonaLbl: Label 'Barcelona', MaxLength = 100;
        BeirutLbl: Label 'Beirut', MaxLength = 100;
        BremerhavenLbl: Label 'Bremerhaven', MaxLength = 100;
        BrisbaneLbl: Label 'Brisbane', MaxLength = 100;
        BuenosAiresLbl: Label 'Buenos Aires', MaxLength = 100;
        BusanLbl: Label 'Busan', MaxLength = 100;
        CallaoLbl: Label 'Callao', MaxLength = 100;
        CapeTownLbl: Label 'Cape Town', MaxLength = 100;
        CartagenaLbl: Label 'Cartagena', MaxLength = 100;
        CasablancaLbl: Label 'Casablanca', MaxLength = 100;
        CharlestonLbl: Label 'Charleston', MaxLength = 100;
        ColomboLbl: Label 'Colombo', MaxLength = 100;
        CopenhagenLbl: Label 'Copenhagen', MaxLength = 100;
        DarEsSalaamLbl: Label 'Dar es Salaam', MaxLength = 100;
        DhakaLbl: Label 'Dhaka', MaxLength = 100;
        DjiboutiLbl: Label 'Djibouti', MaxLength = 100;
        DohaLbl: Label 'Doha', MaxLength = 100;
        DurbanLbl: Label 'Durban', MaxLength = 100;
        FelixstoweLbl: Label 'Felixstowe', MaxLength = 100;
        FremantleLbl: Label 'Fremantle', MaxLength = 100;
        GdanskLbl: Label 'Gdansk', MaxLength = 100;
        GenoaLbl: Label 'Genoa', MaxLength = 100;
        GioiaTauroLbl: Label 'Gioia Tauro', MaxLength = 100;
        GothenburgLbl: Label 'Gothenburg', MaxLength = 100;
        GuangzhouLbl: Label 'Guangzhou', MaxLength = 100;
        GuayaquilLbl: Label 'Guayaquil', MaxLength = 100;
        HaifaLbl: Label 'Haifa', MaxLength = 100;
        HaiPhongLbl: Label 'Hai Phong', MaxLength = 100;
        HelsinkiLbl: Label 'Helsinki', MaxLength = 100;
        HoChiMinhCityLbl: Label 'Ho Chi Minh City', MaxLength = 100;
        HoustonLbl: Label 'Houston', MaxLength = 100;
        JakartaLbl: Label 'Jakarta', MaxLength = 100;
        JeddahLbl: Label 'Jeddah', MaxLength = 100;
        KaohsiungLbl: Label 'Kaohsiung', MaxLength = 100;
        KarachiLbl: Label 'Karachi', MaxLength = 100;
        KeelungLbl: Label 'Keelung', MaxLength = 100;
        KingstonLbl: Label 'Kingston', MaxLength = 100;
        KolkataLbl: Label 'Kolkata', MaxLength = 100;
        KuwaitCityLbl: Label 'Kuwait City', MaxLength = 100;
        LaemChabangLbl: Label 'Laem Chabang', MaxLength = 100;
        LagosLbl: Label 'Lagos', MaxLength = 100;
        LeHavreLbl: Label 'Le Havre', MaxLength = 100;
        LisbonLbl: Label 'Lisbon', MaxLength = 100;
        LongBeachLbl: Label 'Long Beach', MaxLength = 100;
        LosAngelesLbl: Label 'Los Angeles', MaxLength = 100;
        ManilaLbl: Label 'Manila', MaxLength = 100;
        ManzanilloMXLbl: Label 'Manzanillo MX', MaxLength = 100;
        MarseilleLbl: Label 'Marseille', MaxLength = 100;
        MelbourneLbl: Label 'Melbourne', MaxLength = 100;
        MersinLbl: Label 'Mersin', MaxLength = 100;
        MiamiLbl: Label 'Miami', MaxLength = 100;
        MombasaLbl: Label 'Mombasa', MaxLength = 100;
        MontrealLbl: Label 'Montreal', MaxLength = 100;
        MumbaiLbl: Label 'Mumbai', MaxLength = 100;
        MuscatLbl: Label 'Muscat', MaxLength = 100;
        NaplesLbl: Label 'Naples', MaxLength = 100;
        NewYorkLbl: Label 'New York', MaxLength = 100;
        OsloLbl: Label 'Oslo', MaxLength = 100;
        PiraeusLbl: Label 'Piraeus', MaxLength = 100;
        PortKlangLbl: Label 'Port Klang', MaxLength = 100;
        PortSaidLbl: Label 'Port Said', MaxLength = 100;
        QingdaoLbl: Label 'Qingdao', MaxLength = 100;
        RigaLbl: Label 'Riga', MaxLength = 100;
        SanJuanLbl: Label 'San Juan', MaxLength = 100;
        SantosLbl: Label 'Santos', MaxLength = 100;
        SavannahLbl: Label 'Savannah', MaxLength = 100;
        SeattleLbl: Label 'Seattle', MaxLength = 100;
        ShenzhenLbl: Label 'Shenzhen', MaxLength = 100;
        SingaporeLbl: Label 'Singapore', MaxLength = 100;
        StPetersburgLbl: Label 'St. Petersburg', MaxLength = 100;
        SydneyLbl: Label 'Sydney', MaxLength = 100;
        TangerMedLbl: Label 'Tanger Med', MaxLength = 100;
        TanjungPelepasLbl: Label 'Tanjung Pelepas', MaxLength = 100;
        TaurangaLbl: Label 'Tauranga', MaxLength = 100;
        TianjinLbl: Label 'Tianjin', MaxLength = 100;
        TokyoLbl: Label 'Tokyo', MaxLength = 100;
        ValenciaLbl: Label 'Valencia', MaxLength = 100;
        ValparaisoLbl: Label 'Valparaiso', MaxLength = 100;
        VancouverLbl: Label 'Vancouver', MaxLength = 100;
        XiamenLbl: Label 'Xiamen', MaxLength = 100;
        YokohamaLbl: Label 'Yokohama', MaxLength = 100;

        // === Post Codes ===
        PostCode00000Tok: Label '00000', Locked = true, MaxLength = 20;
        PostCode01067Tok: Label '01067', Locked = true, MaxLength = 20;
        PostCode03131Tok: Label '03131', Locked = true, MaxLength = 20;
        PostCode04109Tok: Label '04109', Locked = true, MaxLength = 20;
        PostCode04158SpaceTok: Label '04158 ', Locked = true, MaxLength = 20;
        PostCode04159Tok: Label '04159', Locked = true, MaxLength = 20;
        PostCode04179Tok: Label '04179', Locked = true, MaxLength = 20;
        PostCode04228Tok: Label '04228', Locked = true, MaxLength = 20;
        PostCode04229Tok: Label '04229', Locked = true, MaxLength = 20;
        PostCode04275SpaceTok: Label '04275 ', Locked = true, MaxLength = 20;
        PostCode04275Tok: Label '04275', Locked = true, MaxLength = 20;
        PostCode04277SpaceTok: Label '04277 ', Locked = true, MaxLength = 20;
        PostCode04288Tok: Label '04288', Locked = true, MaxLength = 20;
        PostCode04318SpaceTok: Label '04318 ', Locked = true, MaxLength = 20;
        PostCode04347SpaceTok: Label '04347 ', Locked = true, MaxLength = 20;
        PostCode06108Tok: Label '06108', Locked = true, MaxLength = 20;
        PostCode09111Tok: Label '09111', Locked = true, MaxLength = 20;
        PostCode09113SpaceTok: Label '09113 ', Locked = true, MaxLength = 20;
        PostCode09114SpaceTok: Label '09114 ', Locked = true, MaxLength = 20;
        PostCode09116SpaceTok: Label '09116 ', Locked = true, MaxLength = 20;
        PostCode09123SpaceTok: Label '09123 ', Locked = true, MaxLength = 20;
        PostCode09235SpaceTok: Label '09235 ', Locked = true, MaxLength = 20;
        PostCode09247SpaceTok: Label '09247 ', Locked = true, MaxLength = 20;
        PostCode10178Tok: Label '10178', Locked = true, MaxLength = 20;
        PostCode10243Tok: Label '10243', Locked = true, MaxLength = 20;
        PostCode10405Tok: Label '10405', Locked = true, MaxLength = 20;
        PostCode10435Tok: Label '10435', Locked = true, MaxLength = 20;
        PostCode10629Tok: Label '10629', Locked = true, MaxLength = 20;
        PostCode10719Tok: Label '10719', Locked = true, MaxLength = 20;
        PostCode10785Tok: Label '10785', Locked = true, MaxLength = 20;
        PostCode10969Tok: Label '10969', Locked = true, MaxLength = 20;
        PostCode110019Tok: Label '110019', Locked = true, MaxLength = 20;
        PostCode110020Tok: Label '110020', Locked = true, MaxLength = 20;
        PostCode110092Tok: Label '110092', Locked = true, MaxLength = 20;
        PostCode1100Tok: Label '1100', Locked = true, MaxLength = 20;
        PostCode12043Tok: Label '12043', Locked = true, MaxLength = 20;
        PostCode1230Tok: Label '1230', Locked = true, MaxLength = 20;
        PostCode1330Tok: Label '1330', Locked = true, MaxLength = 20;
        PostCode20095Tok: Label '20095', Locked = true, MaxLength = 20;
        PostCode20144Tok: Label '20144', Locked = true, MaxLength = 20;
        PostCode20251Tok: Label '20251', Locked = true, MaxLength = 20;
        PostCode20354Tok: Label '20354', Locked = true, MaxLength = 20;
        PostCode20457Tok: Label '20457', Locked = true, MaxLength = 20;
        PostCode31011Tok: Label '31011', Locked = true, MaxLength = 20;
        PostCode314400Tok: Label '314400', Locked = true, MaxLength = 20;
        PostCode34540Tok: Label '34540', Locked = true, MaxLength = 20;
        PostCode39100Tok: Label '39100', Locked = true, MaxLength = 20;
        PostCode45128Tok: Label '45128', Locked = true, MaxLength = 20;
        PostCode45130Tok: Label '45130', Locked = true, MaxLength = 20;
        PostCode45219Tok: Label '45219', Locked = true, MaxLength = 20;
        PostCode45307Tok: Label '45307', Locked = true, MaxLength = 20;
        PostCode45476Tok: Label '45476', Locked = true, MaxLength = 20;
        PostCode48143Tok: Label '48143', Locked = true, MaxLength = 20;
        PostCode50667Tok: Label '50667', Locked = true, MaxLength = 20;
        PostCode50672Tok: Label '50672', Locked = true, MaxLength = 20;
        PostCode50823Tok: Label '50823', Locked = true, MaxLength = 20;
        PostCode50931Tok: Label '50931', Locked = true, MaxLength = 20;
        PostCode51105Tok: Label '51105', Locked = true, MaxLength = 20;
        PostCode51310Tok: Label '51310', Locked = true, MaxLength = 20;
        PostCode59013Tok: Label '59013', Locked = true, MaxLength = 20;
        PostCode600001Tok: Label '600001', Locked = true, MaxLength = 20;
        PostCode6331Tok: Label '6331', Locked = true, MaxLength = 20;
        PostCode71063Tok: Label '71063', Locked = true, MaxLength = 20;
        PostCode71065Tok: Label '71065', Locked = true, MaxLength = 20;
        PostCode7600Tok: Label '7600', Locked = true, MaxLength = 20;
        PostCode785641Tok: Label '785641', Locked = true, MaxLength = 20;
        PostCode80336Tok: Label '80336', Locked = true, MaxLength = 20;
        PostCode80539Tok: Label '80539', Locked = true, MaxLength = 20;
        PostCode80798Tok: Label '80798', Locked = true, MaxLength = 20;
        PostCode80802Tok: Label '80802', Locked = true, MaxLength = 20;
        PostCode80997Tok: Label '80997', Locked = true, MaxLength = 20;
        PostCode81243Tok: Label '81243', Locked = true, MaxLength = 20;
        PostCode81667Tok: Label '81667', Locked = true, MaxLength = 20;
        PostCode99084SpaceTok: Label '99084 ', Locked = true, MaxLength = 20;
        PostCode99085SpaceTok: Label '99085 ', Locked = true, MaxLength = 20;
        PostCode99089SpaceTok: Label '99089 ', Locked = true, MaxLength = 20;
        PostCode99094SpaceTok: Label '99094 ', Locked = true, MaxLength = 20;
        PostCode99096SpaceTok: Label '99096 ', Locked = true, MaxLength = 20;
        PostCodeA4101Tok: Label 'A-4101', Locked = true, MaxLength = 20;
        PostCodeA8020Tok: Label 'A-8020', Locked = true, MaxLength = 20;
        PostCodeAT6330Tok: Label 'AT-6330', Locked = true, MaxLength = 20;
        PostCodeBE2880Tok: Label 'BE-2880', Locked = true, MaxLength = 20;
        PostCodeCH6877Tok: Label 'CH-6877', Locked = true, MaxLength = 20;
        PostCodeCH75Tok: Label 'CH-75', Locked = true, MaxLength = 20;
        PostCodeMarktplatz27Tok: Label 'Marktplatz 27', Locked = true, MaxLength = 20;
        PostCodeNum01069Tok: Label '01069', Locked = true, MaxLength = 20;
        PostCodeNum04109Tok: Label '04109', Locked = true, MaxLength = 20;
        PostCodeNum04228Tok: Label '04228', Locked = true, MaxLength = 20;
        PostCodeNum04315Tok: Label '04315', Locked = true, MaxLength = 20;
        PostCodeNum06108Tok: Label '06108', Locked = true, MaxLength = 20;
        PostCodeNum10115Tok: Label '10115', Locked = true, MaxLength = 20;
        PostCodeNum10967Tok: Label '10967', Locked = true, MaxLength = 20;
        PostCodeNum12163Tok: Label '12163', Locked = true, MaxLength = 20;
        PostCodeNum12345Tok: Label '12345', Locked = true, MaxLength = 20;
        PostCodeNum20095Tok: Label '20095', Locked = true, MaxLength = 20;
        PostCodeNum20457Tok: Label '20457', Locked = true, MaxLength = 20;
        PostCodeNum2100Tok: Label '2100', Locked = true, MaxLength = 20;
        PostCodeNum21073Tok: Label '21073', Locked = true, MaxLength = 20;
        PostCodeNum22041Tok: Label '22041', Locked = true, MaxLength = 20;
        PostCodeNum23552Tok: Label '23552', Locked = true, MaxLength = 20;
        PostCodeNum28195Tok: Label '28195', Locked = true, MaxLength = 20;
        PostCodeNum33602Tok: Label '33602', Locked = true, MaxLength = 20;
        PostCodeNum35390Tok: Label '35390', Locked = true, MaxLength = 20;
        PostCodeNum37073Tok: Label '37073', Locked = true, MaxLength = 20;
        PostCodeNum39104Tok: Label '39104', Locked = true, MaxLength = 20;
        PostCodeNum4020Tok: Label '4020', Locked = true, MaxLength = 20;
        PostCodeNum40211Tok: Label '40211', Locked = true, MaxLength = 20;
        PostCodeNum40212Tok: Label '40212', Locked = true, MaxLength = 20;
        PostCodeNum40764Tok: Label '40764', Locked = true, MaxLength = 20;
        PostCodeNum44137Tok: Label '44137', Locked = true, MaxLength = 20;
        PostCodeNum45127Tok: Label '45127', Locked = true, MaxLength = 20;
        PostCodeNum45133Tok: Label '45133', Locked = true, MaxLength = 20;
        PostCodeNum48143Tok: Label '48143', Locked = true, MaxLength = 20;
        PostCodeNum49293Tok: Label '49293', Locked = true, MaxLength = 20;
        PostCodeNum5020Tok: Label '5020', Locked = true, MaxLength = 20;
        PostCodeNum50667Tok: Label '50667', Locked = true, MaxLength = 20;
        PostCodeNum54290Tok: Label '54290', Locked = true, MaxLength = 20;
        PostCodeNum6020Tok: Label '6020', Locked = true, MaxLength = 20;
        PostCodeNum60311Tok: Label '60311', Locked = true, MaxLength = 20;
        PostCodeNum60313Tok: Label '60313', Locked = true, MaxLength = 20;
        PostCodeNum65183Tok: Label '65183', Locked = true, MaxLength = 20;
        PostCodeNum66111Tok: Label '66111', Locked = true, MaxLength = 20;
        PostCodeNum70173Tok: Label '70173', Locked = true, MaxLength = 20;
        PostCodeNum76133Tok: Label '76133', Locked = true, MaxLength = 20;
        PostCodeNum77652Tok: Label '77652', Locked = true, MaxLength = 20;
        PostCodeNum80331Tok: Label '80331', Locked = true, MaxLength = 20;
        PostCodeNum81243Tok: Label '81243', Locked = true, MaxLength = 20;
        PostCodeNum83022Tok: Label '83022', Locked = true, MaxLength = 20;
        PostCodeNum86150Tok: Label '86150', Locked = true, MaxLength = 20;
        PostCodeNum90402Tok: Label '90402', Locked = true, MaxLength = 20;
        PostCodeNum97070Tok: Label '97070', Locked = true, MaxLength = 20;
        PostCodeNum98765Tok: Label '98765', Locked = true, MaxLength = 20;

        // === Streets ===
        Address1467ARoadNo13Tok: Label '1467/A, Road No. 13', Locked = true, MaxLength = 100;
        AddressAeussereZwickauerStr41Lbl: Label 'Aeussere-Zwickauer-Str. 41', MaxLength = 100;
        AddressAlexanderplatz15Tok: Label 'Alexanderplatz 15', Locked = true, MaxLength = 100;
        AddressAugustBebelStrae201Lbl: Label 'August-Bebel-Straße 201', MaxLength = 100;
        AddressAugustBebelStrasseTok: Label 'August-Bebel-Straße', Locked = true, MaxLength = 100;
        AddressBachstrae123Lbl: Label 'Bachstraße 123', MaxLength = 100;
        AddressBachstrasse21Tok: Label 'Bachstraße 21', Locked = true, MaxLength = 100;
        AddressBadenWrttembergstrasse101Lbl: Label 'Baden-Württembergstrasse 101', MaxLength = 100;
        AddressBahnhofstrasse971Lbl: Label 'Bahnhofstrasse 971', MaxLength = 100;
        AddressBaishiqiaoRoadTok: Label 'Baishiqiao Road', Locked = true, MaxLength = 100;
        AddressBeethovenstrae22Lbl: Label 'Beethovenstraße 22', MaxLength = 100;
        AddressBeethovenstrasse11Tok: Label 'Beethovenstrasse 11', Locked = true, MaxLength = 100;
        AddressBeethovenstrasse22Tok: Label 'Beethovenstraße 22', Locked = true, MaxLength = 100;
        AddressBeethovenweg16Tok: Label 'Beethovenweg 16', Locked = true, MaxLength = 100;
        AddressBeethovenweg28Tok: Label 'Beethovenweg 28', Locked = true, MaxLength = 100;
        AddressBergstrae42Lbl: Label 'Bergstraße 42', MaxLength = 100;
        AddressBergstrae78Lbl: Label 'Bergstraße 78', MaxLength = 100;
        AddressBismarckplatz3Tok: Label 'Bismarckplatz 3', Locked = true, MaxLength = 100;
        AddressBismarckstrae4cLbl: Label 'Bismarckstraße 4c', MaxLength = 100;
        AddressBonnerplatz4Lbl: Label 'Bonnerplatz 4', MaxLength = 100;
        AddressBrckenstrae6Lbl: Label 'Brückenstraße 6', MaxLength = 100;
        AddressBrgerplatz122Lbl: Label 'Bürgerplatz 122', MaxLength = 100;
        AddressBrgerstrae85Lbl: Label 'Bürgerstraße 85', MaxLength = 100;
        AddressBuchungsweg2Tok: Label 'Buchungsweg 2', Locked = true, MaxLength = 100;
        AddressBuergerplatz12Tok: Label 'Bürgerplatz 12', Locked = true, MaxLength = 100;
        AddressBuergerplatz17Tok: Label 'Bürgerplatz 17', Locked = true, MaxLength = 100;
        AddressBuergerstrasse8Tok: Label 'Bürgerstraße 8', Locked = true, MaxLength = 100;
        AddressBuergerweg18Tok: Label 'Bürgerweg 18', Locked = true, MaxLength = 100;
        AddressChemnitzerplatz27Lbl: Label 'Chemnitzerplatz 27', MaxLength = 100;
        AddressConstructionBuildingTok: Label 'Construction Building', Locked = true, MaxLength = 100;
        AddressDarHouseJinnahStreetTok: Label 'Dar House, Jinnah Street', Locked = true, MaxLength = 100;
        AddressDorfstrae38Lbl: Label 'Dorfstraße 38', MaxLength = 100;
        AddressDortmundplatz15Lbl: Label 'Dortmundplatz 15', MaxLength = 100;
        AddressEdelsteinweg22Lbl: Label 'Edelsteinweg 22', MaxLength = 100;
        AddressEgerlandstr1Lbl: Label 'Egerlandstr. 1', MaxLength = 100;
        AddressEinsteinstrae30Lbl: Label 'Einsteinstraße 30', MaxLength = 100;
        AddressEleganzstrae15Lbl: Label 'Eleganzstraße 15', MaxLength = 100;
        AddressElisabethinergasse22Tok: Label 'Elisabethinergasse 22', Locked = true, MaxLength = 100;
        AddressEmslandallee77Lbl: Label 'Emslandallee 77', MaxLength = 100;
        AddressFeldweg2Lbl: Label 'Feldweg 2', MaxLength = 100;
        AddressFriedenstrae33Lbl: Label 'Friedenstraße 33', MaxLength = 100;
        AddressFriedrichstrasse28Tok: Label 'Friedrichstraße 28', Locked = true, MaxLength = 100;
        AddressGartenstrae3Lbl: Label 'Gartenstraße 3', MaxLength = 100;
        AddressGeorgSchumannStrae101Lbl: Label 'Georg-Schumann-Straße 101', MaxLength = 100;
        AddressGeorgSchumannStrasse150Tok: Label 'Georg-Schumann-Straße 150', Locked = true, MaxLength = 100;
        AddressGeorgSchwarzStrae789Lbl: Label 'Georg-Schwarz-Straße 789', MaxLength = 100;
        AddressGeorgSchwarzStrasse140Tok: Label 'Georg-Schwarz-Straße 140', Locked = true, MaxLength = 100;
        AddressGoetheallee33Tok: Label 'Goetheallee 33', Locked = true, MaxLength = 100;
        AddressGoetheplatz157Lbl: Label 'Goetheplatz 157', MaxLength = 100;
        AddressGoetheplatz15Tok: Label 'Goetheplatz 15', Locked = true, MaxLength = 100;
        AddressGoetheplatz30Lbl: Label 'Goetheplatz 30', MaxLength = 100;
        AddressGoetheplatz3Tok: Label 'Goetheplatz 3', Locked = true, MaxLength = 100;
        AddressGoethestrasse19Tok: Label 'Goethestraße 19', Locked = true, MaxLength = 100;
        AddressGoethestrasse25Tok: Label 'Goethestraße 25', Locked = true, MaxLength = 100;
        AddressGrneStraе99Lbl: Label 'Grüne Straße 99', MaxLength = 100;
        AddressGutenbergplatz6Tok: Label 'Gutenbergplatz 6', Locked = true, MaxLength = 100;
        AddressGutenbergstrasse5Tok: Label 'Gutenbergstraße 5', Locked = true, MaxLength = 100;
        AddressGutenbergweg6Tok: Label 'Gutenbergweg 6', Locked = true, MaxLength = 100;
        AddressGutenbergweg9Tok: Label 'Gutenbergweg 9', Locked = true, MaxLength = 100;
        AddressHauptstr17aLbl: Label 'Hauptstr. 17 a', MaxLength = 100;
        AddressHauptstrae1Lbl: Label 'Hauptstraße 1', MaxLength = 100;
        AddressHauptstrae5Lbl: Label 'Hauptstraße 5', MaxLength = 100;
        AddressHauptstrasse15Tok: Label 'Hauptstraße 15', Locked = true, MaxLength = 100;
        AddressHauptstrasseTok: Label 'Hauptstraße', Locked = true, MaxLength = 100;
        AddressHavelallee128Lbl: Label 'Havelallee 128', MaxLength = 100;
        AddressHerrmannplatz1Lbl: Label 'Herrmannplatz 1', MaxLength = 100;
        AddressHerrmanplatz7Lbl: Label 'Herrmanplatz 7', MaxLength = 100;
        AddressHessenweg6Lbl: Label 'Hessenweg 6', MaxLength = 100;
        AddressHintergasse12Lbl: Label 'Hintergasse 12', MaxLength = 100;
        AddressHohenstaufenstrasse27Tok: Label 'Hohenstaufenstraße 27', Locked = true, MaxLength = 100;
        AddressHolstenstr63Lbl: Label 'Holstenstr. 63', MaxLength = 100;
        AddressHouse36Road18Sector7Tok: Label 'House-36, Road-18, Sector-7', Locked = true, MaxLength = 100;
        AddressHumboldtstrasse11Tok: Label 'Humboldtstraße 11', Locked = true, MaxLength = 100;
        AddressHumboldtstrasse14Tok: Label 'Humboldtstraße 14', Locked = true, MaxLength = 100;
        AddressHumboldtstrasse32Tok: Label 'Humboldtstraße 32', Locked = true, MaxLength = 100;
        AddressJlichplatz43Lbl: Label 'Jülichplatz 43', MaxLength = 100;
        AddressJuedenstr6Lbl: Label 'Juedenstr. 6', MaxLength = 100;
        AddressKarlLiebknechtStrae456Lbl: Label 'Karl-Liebknecht-Straße 456', MaxLength = 100;
        AddressKarlLiebknechtStrasse141Tok: Label 'Karl-Liebknecht-Straße 141', Locked = true, MaxLength = 100;
        AddressKarlMarxStrasse25Tok: Label 'Karl-Marx-Straße 25', Locked = true, MaxLength = 100;
        AddressKielstrasse3Lbl: Label 'Kielstrasse 3', MaxLength = 100;
        AddressKirchenstr2Lbl: Label 'Kirchenstr. 2', MaxLength = 100;
        AddressKirchstrae80Lbl: Label 'Kirchstraße 80', MaxLength = 100;
        AddressKnigstrae22Lbl: Label 'Königstraße 22', MaxLength = 100;
        AddressKruindersweg94Lbl: Label 'Kruindersweg 94', MaxLength = 100;
        AddressKurtEisnerStrae301Lbl: Label 'Kurt-Eisner-Straße 301', MaxLength = 100;
        AddressKurtEisnerStrasseTok: Label 'Kurt-Eisner-Straße', Locked = true, MaxLength = 100;
        AddressLadestr210Tok: Label 'Ladestr. 2-10', Locked = true, MaxLength = 100;
        AddressLahnplatz202Lbl: Label 'Lahnplatz 202', MaxLength = 100;
        AddressLessingstrae14Lbl: Label 'Lessingstraße 14', MaxLength = 100;
        AddressLindenstrae1Lbl: Label 'Lindenstraße 1', MaxLength = 100;
        AddressLudwigsburgerstrasse2Lbl: Label 'Ludwigsburgerstrasse 2', MaxLength = 100;
        AddressLutherallee12Tok: Label 'Lutherallee 12', Locked = true, MaxLength = 100;
        AddressLutherplatz141Lbl: Label 'Lutherplatz 141', MaxLength = 100;
        AddressLutherplatz14Tok: Label 'Lutherplatz 14', Locked = true, MaxLength = 100;
        AddressLutherplatz9Tok: Label 'Lutherplatz 9', Locked = true, MaxLength = 100;
        AddressMagdeburgerplatz116Lbl: Label 'Magdeburgerplatz 116', MaxLength = 100;
        AddressMannheimerweg147Lbl: Label 'Mannheimerweg 147', MaxLength = 100;
        AddressMarienstr14Lbl: Label 'Marienstr. 14', MaxLength = 100;
        AddressMarktplatz14Tok: Label 'Marktplatz 14', Locked = true, MaxLength = 100;
        AddressMarktstrae6aLbl: Label 'Marktstraße 6a', MaxLength = 100;
        AddressMhlenweg1501Lbl: Label 'Mühlenweg 1501', MaxLength = 100;
        AddressMnchnerstrasse404Lbl: Label 'Münchnerstrasse 404', MaxLength = 100;
        AddressModestrae12Lbl: Label 'Modestraße 12', MaxLength = 100;
        AddressMozartstrasse8Tok: Label 'Mozartstraße 8', Locked = true, MaxLength = 100;
        AddressMozartweg14Tok: Label 'Mozartweg 14', Locked = true, MaxLength = 100;
        AddressMozartweg20Tok: Label 'Mozartweg 20', Locked = true, MaxLength = 100;
        AddressMozartweg24Lbl: Label 'Mozartweg 24', MaxLength = 100;
        AddressMozartweg5Lbl: Label 'Mozartweg 5', MaxLength = 100;
        AddressMusterstrae1Lbl: Label 'Musterstraße 1', MaxLength = 100;
        AddressNeukllnerstrasse64Lbl: Label 'Neuköllnerstrasse 64', MaxLength = 100;
        AddressNeustrelitzplatz47Lbl: Label 'Neustrelitzplatz 47', MaxLength = 100;
        AddressNingboRoad231cTok: Label 'Ningbo Road 231c', Locked = true, MaxLength = 100;
        AddressNum10GGlamourStrNFashionLbl: Label '10,G. Glamour Str., N. Fashion', MaxLength = 100;
        AddressOldenburgerweg23Lbl: Label 'Oldenburgerweg 23', MaxLength = 100;
        AddressPaderbornerweg303Lbl: Label 'Paderbornerweg 303', MaxLength = 100;
        AddressPlazaAve1101Lbl: Label 'Plaza Ave 1101', MaxLength = 100;
        AddressPoststrae123Lbl: Label 'Poststraße 123', MaxLength = 100;
        AddressPrenzlauerAllee9Tok: Label 'Prenzlauer Allee 9', Locked = true, MaxLength = 100;
        AddressRheinlandweg46Lbl: Label 'Rheinlandweg 46', MaxLength = 100;
        AddressRingstrae54Lbl: Label 'Ringstraße 54', MaxLength = 100;
        AddressRosenheimerstrasse147Lbl: Label 'Rosenheimerstrasse 147', MaxLength = 100;
        AddressRosenstr25Lbl: Label 'Rosenstr. 25', MaxLength = 100;
        AddressRosenstrae54Lbl: Label 'Rosenstraße 54', MaxLength = 100;
        AddressSalzburgerPlatz21CLbl: Label 'Salzburger Platz 21C', MaxLength = 100;
        AddressSamtweg7Lbl: Label 'Samtweg 7', MaxLength = 100;
        AddressSchillerplatz7Tok: Label 'Schillerplatz 7', Locked = true, MaxLength = 100;
        AddressSchillerstrae7Lbl: Label 'Schillerstraße 7', MaxLength = 100;
        AddressSchillerweg14Tok: Label 'Schillerweg 14', Locked = true, MaxLength = 100;
        AddressSchillerweg81Lbl: Label 'Schillerweg 81', MaxLength = 100;
        AddressSchillerweg8Tok: Label 'Schillerweg 8', Locked = true, MaxLength = 100;
        AddressSchlossplatz14Tok: Label 'Schlossplatz 14', Locked = true, MaxLength = 100;
        AddressSchlossplatz22Tok: Label 'Schlossplatz 22', Locked = true, MaxLength = 100;
        AddressSchlossplatz9Tok: Label 'Schlossplatz 9,', Locked = true, MaxLength = 100;
        AddressSchlossstr14Lbl: Label 'Schlossstr. 14', MaxLength = 100;
        AddressSchlossstrae37Lbl: Label 'Schlossstraße 37', MaxLength = 100;
        AddressSchlossstrasse30Tok: Label 'Schlossstraße 30', Locked = true, MaxLength = 100;
        AddressSchoenhauserAllee18Tok: Label 'Schönhauser Allee 18', Locked = true, MaxLength = 100;
        AddressSchuhgasse3Lbl: Label 'Schuhgasse 3', MaxLength = 100;
        AddressSchumannstrae6Lbl: Label 'Schumannstraße 6', MaxLength = 100;
        AddressSirupminenstrasse3Tok: Label 'Sirupminenstraße 34', Locked = true, MaxLength = 100;
        AddressSpandauerStrasse7Tok: Label 'Spandauer Straße 7', Locked = true, MaxLength = 100;
        AddressSportplatz10Lbl: Label 'Sportplatz 10', MaxLength = 100;
        AddressSteinstr11Lbl: Label 'Steinstr. 11', MaxLength = 100;
        AddressStrDerNationen62Tok: Label 'Str. der Nationen 62', Locked = true, MaxLength = 100;
        AddressTalstrae3Lbl: Label 'Talstraße 3', MaxLength = 100;
        AddressTalstrae4Lbl: Label 'Talstraße  4', MaxLength = 100;
        AddressTextilweg8Lbl: Label 'Textilweg 8', MaxLength = 100;
        AddressTiergartenstrasse12Tok: Label 'Tiergartenstraße 12', Locked = true, MaxLength = 100;
        AddressVeitscherstr5Lbl: Label 'Veitscherstr. 5', MaxLength = 100;
        AddressVogatsikouStr8Lbl: Label 'Vogatsikou Str. 8', MaxLength = 100;
        AddressWaldweg35Lbl: Label 'Waldweg 35', MaxLength = 100;
        AddressWarschauerStrasse33Tok: Label 'Warschauer Straße 33', Locked = true, MaxLength = 100;
        AddressWeselplatz2Lbl: Label 'Weselplatz 2', MaxLength = 100;
        AddressWettinerstrae181Lbl: Label 'Wettinerstraße 181', MaxLength = 100;
        AddressWettinerstrasse18Tok: Label 'Wettinerstraße 18', Locked = true, MaxLength = 100;
        AddressWettinerstrasse25Tok: Label 'Wettinerstraße 25', Locked = true, MaxLength = 100;
        AddressWettinerstrasse35Tok: Label 'Wettinerstraße 35', Locked = true, MaxLength = 100;
        AddressWilmersdorferStrasse14Tok: Label 'Wilmersdorfer Straße 14', Locked = true, MaxLength = 100;
        AddressWrzburgerstrasse15Lbl: Label 'Würzburgerstrasse 15', MaxLength = 100;
        AugustBebelStr201Lbl: Label 'August-Bebel-Straße 201', MaxLength = 100;
        BornaerStrTok: Label 'BornaerStrasse', Locked = true, MaxLength = 100;
        CityCLLeewardenLbl: Label 'CL Leewarden', MaxLength = 30;
        CityLichtenvoordeLbl: Label 'Lichtenvoorde', MaxLength = 30;
        CityMitterdorfLbl: Label 'Mitterdorf', MaxLength = 30;
        KarlLiebknechtStr456Lbl: Label 'Karl-Liebknecht-Straße 456', MaxLength = 100;
        KoppenstrasseTok: Label 'Koppenstrasse', Locked = true, MaxLength = 100;
        MarktplatzTok: Label 'Marktplatz', Locked = true, MaxLength = 100;

        // === Countries ===
        AddressSauerlandring2Lbl: Label 'Sauerlandring 2', MaxLength = 100;
        CityFriedlandLbl: Label 'Friedland', MaxLength = 30;

        // === Miscellaneous ===
        Address14339ShinIIBuildTok: Label '143-39, Shin II Build.', Locked = true, MaxLength = 100;
        Address22848JayangDongTok: Label '228-48 Jayang-Dong', Locked = true, MaxLength = 100;
        Address23AJinrunBuildingNo6019Tok: Label '23-A, Jinrun Building, No. 6019', Locked = true, MaxLength = 100;
        Address2Postfach104142Lbl: Label 'Postfach 104142', MaxLength = 50;
        AddressA165PreetViharTok: Label 'A-165, Preet Vihar', Locked = true, MaxLength = 100;
        AddressA292OkhlaIndlTok: Label 'A-292, Okhla Indl.', Locked = true, MaxLength = 100;
        AddressBcsiu250Lbl: Label 'B''csi u. 250.', MaxLength = 100;
        AddressCivicCenterTok: Label 'Civic Center', Locked = true, MaxLength = 100;
        AddressDobongGuTok: Label 'Dobong-Gu', Locked = true, MaxLength = 100;
        AddressFountainBusinessParkBuilding3Tok: Label 'Fountain Business Park - Building nr 3', Locked = true, MaxLength = 100;
        AddressGuenesliBaglarMahTok: Label 'Günesli Baglar Mah.', Locked = true, MaxLength = 100;
        AddressHafenCity88Lbl: Label 'Hafen City 88', MaxLength = 100;
        AddressHauptbahnhof1Lbl: Label 'Hauptbahnhof 1', MaxLength = 100;
        AddressHolsteinring12Lbl: Label 'Holsteinring 12', MaxLength = 100;
        AddressHottingawei1aLbl: Label 'Hottingawei 1 a', MaxLength = 100;
        AddressImBoesch104Tok: Label 'Im Bösch 104', Locked = true, MaxLength = 100;
        AddressImSommerfeld18Lbl: Label 'Im Sommerfeld 18', MaxLength = 100;
        AddressJuriGagarinRing1Tok: Label 'Juri-Gagarin-Ring 1', Locked = true, MaxLength = 100;
        AddressKurfuerstendamm22Tok: Label 'Kurfürstendamm 22', Locked = true, MaxLength = 100;
        AddressMarkt5Lbl: Label 'Markt 5', MaxLength = 100;
        AddressMuehlenkamp48Lbl: Label 'Muehlenkamp 48', MaxLength = 100;
        AddressNieuwestad93Lbl: Label 'Nieuwestad 93', MaxLength = 100;
        AddressPlot47Sector7ATok: Label 'Plot 47, Sector 7-A', Locked = true, MaxLength = 100;
        AddressPostfach106Tok: Label 'Postfach 106', Locked = true, MaxLength = 100;
        AddressPostfach1169Lbl: Label 'Postfach 1169', MaxLength = 100;
        AddressPostfach49Tok: Label 'Postfach 49', Locked = true, MaxLength = 100;
        AddressPostfachPOBTok: Label 'Postfach P. O. B.', Locked = true, MaxLength = 100;
        AddressPresovsko5Lbl: Label 'Presovsko 5', MaxLength = 100;
        AddressReskaCesta14Tok: Label 'Reska Cesta 14', Locked = true, MaxLength = 100;
        AddressRindermarkt8Lbl: Label 'Rindermarkt 8', MaxLength = 100;
        AddressSilkevej44Lbl: Label 'Silkevej 44', MaxLength = 100;
        AddressTeypuraCrowkMubarikPuTok: Label 'Teypura Chowk, Mubarik Pu', Locked = true, MaxLength = 100;
        AddressTorvegade37Lbl: Label 'Torvegade 37', MaxLength = 100;
        AddressVialeEFermi5Tok: Label 'Viale E. Fermi 5', Locked = true, MaxLength = 100;
        AddressViaNegrelli6Tok: Label 'Via Negrelli 6', Locked = true, MaxLength = 100;
        AddressViaRoma23Tok: Label 'Via Roma 23', Locked = true, MaxLength = 100;
        AddressViaSantApolonia32Tok: Label 'Via Sant Apolonia 32', Locked = true, MaxLength = 100;
        AddressXiguoTangnanTok: Label 'Xiguo, Tangnan', Locked = true, MaxLength = 100;
        AddressXuangLu568Tok: Label 'Xuang Lu 568', Locked = true, MaxLength = 100;
        AddressYatapDongPundangKuTok: Label 'Yatap-Dong, Pundang-Ku', Locked = true, MaxLength = 100;
        CityAlmeloLbl: Label 'Almelo', MaxLength = 30;
        CityAnkhMorporkLbl: Label 'Ankh Morpork', MaxLength = 30;
        CityAscherslebenLbl: Label 'Aschersleben', MaxLength = 30;
        CityAsoloTVLbl: Label 'Asolo (TV)', MaxLength = 30;
        CityAthenLbl: Label 'Athen', MaxLength = 30;
        CityAugsburgLbl: Label 'Augsburg', MaxLength = 30;
        CityBeijingLbl: Label 'Beijing', MaxLength = 30;
        CityBielefeldLbl: Label 'Bielefeld', MaxLength = 30;
        CityBornemLbl: Label 'Bornem', MaxLength = 30;
        CityBornovaIzmirLbl: Label 'Bornova-Izmir', MaxLength = 30;
        CityBozenBolzanoLbl: Label 'Bozen/Bolzano', MaxLength = 30;
        CityBrannenburgLbl: Label 'Brannenburg', MaxLength = 30;
        CityBremenLbl: Label 'Bremen', MaxLength = 30;
        CityBrstadtLbl: Label 'Bärstadt', MaxLength = 30;
        CityBuehlLbl: Label 'Buehl', MaxLength = 30;
        CityChemnitzLbl: Label 'Chemnitz', MaxLength = 30;
        CityColdrerioLbl: Label 'Coldrerio', MaxLength = 30;
        CityDarscheidLbl: Label 'Darscheid', MaxLength = 30;
        CityDhakaLbl: Label 'Dhaka', MaxLength = 30;
        CityDornstadtLbl: Label 'Dornstadt', MaxLength = 30;
        CityDortmundLbl: Label 'Dortmund', MaxLength = 30;
        CityDsseldorfLbl: Label 'Düsseldorf', MaxLength = 30;
        CityDuesseldorfLbl: Label 'Duesseldorf', MaxLength = 30;
        CityErfurtLbl: Label 'Erfurt', MaxLength = 30;
        CityEsbjergLbl: Label 'Esbjerg', MaxLength = 30;
        CityEssenLbl: Label 'Essen', MaxLength = 30;
        CityFeldkirchenDonauLbl: Label 'Feldkirchen/Donau', MaxLength = 30;
        CityForchheimLbl: Label 'Forchheim', MaxLength = 30;
        CityFrankfurtMainLbl: Label 'Frankfurt/Main', MaxLength = 30;
        CityFuldaLbl: Label 'Fulda', MaxLength = 30;
        CityGelsenkirchenLbl: Label 'Gelsenkirchen', MaxLength = 30;
        CityGieenLbl: Label 'Gießen', MaxLength = 30;
        CityGiessenLbl: Label 'Giessen', MaxLength = 30;
        CityGlauchauLbl: Label 'Glauchau', MaxLength = 30;
        CityGoeppingenLbl: Label 'Goeppingen', MaxLength = 30;
        CityGoettingenLbl: Label 'Goettingen', MaxLength = 30;
        CityGrazLbl: Label 'Graz', MaxLength = 30;
        CityGttingenLbl: Label 'Göttingen', MaxLength = 30;
        CityHammLbl: Label 'Hamm', MaxLength = 30;
        CityHomburgLbl: Label 'Homburg', MaxLength = 30;
        CityHunenbergLbl: Label 'Hünenberg', MaxLength = 30;
        CityInnsbruckLbl: Label 'Innsbruck', MaxLength = 30;
        CityKaprunLbl: Label 'Kaprun', MaxLength = 30;
        CityKarachiLbl: Label 'Karachi', MaxLength = 30;
        CityKarlsruheLbl: Label 'Karlsruhe', MaxLength = 30;
        CityKbenhavnLbl: Label 'København Ø', MaxLength = 30;
        CityKenzingenLbl: Label 'Kenzingen', MaxLength = 30;
        CityKocevjeLbl: Label 'Kocevje', MaxLength = 30;
        CityKrumbachLbl: Label 'Krumbach', MaxLength = 30;
        CityKufsteinLbl: Label 'Kufstein', MaxLength = 30;
        CityKyungkiDoLbl: Label 'Kyungki-Do', MaxLength = 30;
        CityLahoreLbl: Label 'Lahore', MaxLength = 30;
        CityLangenfeldLbl: Label 'Langenfeld', MaxLength = 30;
        CityLangenLbl: Label 'Langen', MaxLength = 30;
        CityLbeckLbl: Label 'Lübeck', MaxLength = 30;
        CityLinzLbl: Label 'Linz', MaxLength = 30;
        CityLondonW86NALbl: Label 'London W8 6 NA', MaxLength = 30;
        CityLuedinghausenLbl: Label 'Luedinghausen', MaxLength = 30;
        CityMaasmechelenLbl: Label 'Maasmechelen', MaxLength = 30;
        CityMagdeburgLbl: Label 'Magdeburg', MaxLength = 30;
        CityMnchenLbl: Label 'München', MaxLength = 30;
        CityMnsterLbl: Label 'Münster', MaxLength = 30;
        CityMontemurloPoLbl: Label 'Montemurlo PO', MaxLength = 30;
        CityMuenchenLbl: Label 'Muenchen', MaxLength = 30;
        CityMuensterLbl: Label 'Muenster', MaxLength = 30;
        CityMusterstadtLbl: Label 'Musterstadt', MaxLength = 30;
        CityNeuDelhiLbl: Label 'Neu-Delhi', MaxLength = 30;
        CityNeuWulmstorfLbl: Label 'Neu Wulmstorf', MaxLength = 30;
        CityNrnbergLbl: Label 'Nürnberg', MaxLength = 30;
        CityOeldeLbl: Label 'Oelde', MaxLength = 30;
        CityOffenburgLbl: Label 'Offenburg', MaxLength = 30;
        CityPaderbornLbl: Label 'Paderborn', MaxLength = 30;
        CityPilsenLbl: Label 'Pilsen', MaxLength = 30;
        CityRahdenLbl: Label 'Rahden', MaxLength = 30;
        CityRoemhildLbl: Label 'Roemhild', MaxLength = 30;
        CityRosenheimLbl: Label 'Rosenheim', MaxLength = 30;
        CitySaarbrckenLbl: Label 'Saarbrücken', MaxLength = 30;
        CitySalzburgLbl: Label 'Salzburg', MaxLength = 30;
        CitySchenefeldHolsteinLbl: Label 'Schenefeld/Holstein', MaxLength = 30;
        CitySchweinfurtLbl: Label 'Schweinfurt', MaxLength = 30;
        CitySeoulLbl: Label 'Seoul', MaxLength = 30;
        CityShenZhenLbl: Label 'Shen Zhen', MaxLength = 30;
        CitySialkotLbl: Label 'Sialkot', MaxLength = 30;
        CitySiegburgLbl: Label 'Siegburg', MaxLength = 30;
        CitySindelfingenLbl: Label 'Sindelfingen', MaxLength = 30;
        CityStMoritzLbl: Label '0  St.Moritz', MaxLength = 30;
        CityTahlheimLbl: Label 'Tahlheim', MaxLength = 30;
        CityThessalonikiLbl: Label 'Thessaloniki', MaxLength = 30;
        CityTraunLbl: Label 'Traun', MaxLength = 30;
        CityTrierLbl: Label 'Trier', MaxLength = 30;
        CityTuttlingenLbl: Label 'Tuttlingen', MaxLength = 30;
        CityUntergriesbachLbl: Label 'Untergriesbach', MaxLength = 30;
        CityWiesbadenLbl: Label 'Wiesbaden', MaxLength = 30;
        CityWissenLbl: Label 'Wissen', MaxLength = 30;
        CityWolfenbuettelLbl: Label 'Wolfenbuettel', MaxLength = 30;
        CityWommelsLbl: Label 'Wommels', MaxLength = 30;
        CityWrzburgLbl: Label 'Würzburg', MaxLength = 30;
        CityZhejiangLbl: Label 'Zhejiang', MaxLength = 30;
        CityZhuhaiLbl: Label 'Zhuhai', MaxLength = 30;
        CityZuerichLbl: Label 'Zuerich', MaxLength = 30;
        CityZwickauLbl: Label 'Zwickau', MaxLength = 30;
        FrankfurtAmMainLbl: Label 'FrankfurtAmMain', MaxLength = 100;
        HalleSaaleLbl: Label 'HalleSaale', MaxLength = 30;
        MarktTok: Label 'Markt', Locked = true, MaxLength = 100;
        NeumarktTok: Label 'Neumarkt', Locked = true, MaxLength = 100;
        PrinzipalmarktTok: Label 'Prinzipalmarkt', Locked = true, MaxLength = 100;

    var
        Address2GutenbergPlatz6Lbl: Label 'Gutenbergplatz 6', MaxLength = 50;
        Address2SchoenHauserAllee18Lbl: Label 'Schönhauser Allee 18', MaxLength = 50;
        Address2GalileiStraat10Lbl: Label 'Galileistraat 10-7131 PE', MaxLength = 50;
        Address2CVanKerckhovenLbl: Label 'C. VanKerckhovenstraat 110', MaxLength = 50;
        Address2PlotNo46Sector78Lbl: Label 'Plot.No. 46  Sector 7-8', MaxLength = 50;
        Address2ShennanRoadLbl: Label 'Shennan Road', MaxLength = 50;
        Address2YalcinKoresCadLbl: Label 'Yalcin Kores Cad.', MaxLength = 50;
        Address2TanneryZoneKorangiLbl: Label 'Tannery Zone, Korangi Ind.Area', MaxLength = 50;
        Address2UniversiteCad3741Lbl: Label 'Universite Cad. 374/1', MaxLength = 50;
        Address2SamsungDongKangLbl: Label 'Samsung Dong, Kang Nam-Gu', MaxLength = 50;
        Address2AreaPhase1Lbl: Label 'Area Phase - I', MaxLength = 50;
        Address2HaidanDistrictLbl: Label 'Haidan District', MaxLength = 50;
        Address26FloorHainingLbl: Label '6 Floor, Haining', MaxLength = 50;
        Address2GovindpuriLbl: Label 'Govindpuri', MaxLength = 50;
        Address2YangJae2DongLbl: Label 'Yang-Jae 2Dong', MaxLength = 50;
        Address2Postfach4524Lbl: Label 'Postfach 4524', MaxLength = 50;
        Address2SeongNamCityLbl: Label 'Seong Nam City', MaxLength = 50;
        Address2MuradiaRoadModelTownLbl: Label 'Muradia Road, Model Town', MaxLength = 50;

    // === Cities ===

    procedure GetAddressNingboRoad231cTok(): Text[100]
    begin
        exit(AddressNingboRoad231cTok);
    end;

    procedure GetAddressOldenburgerweg23Lbl(): Text[100]
    begin
        exit(AddressOldenburgerweg23Lbl);
    end;

    procedure GetBerlinLbl(): Text[30]
    begin
        exit(BerlinLbl);
    end;

    procedure GetChennaiLbl(): Text[100]
    begin
        exit(ChennaiLbl);
    end;

    procedure GetChittagongLbl(): Text[100]
    begin
        exit(ChittagongLbl);
    end;

    procedure GetCityBerlinLbl(): Text[30]
    begin
        exit(CityBerlinLbl);
    end;

    procedure GetCityChennaiLbl(): Text[30]
    begin
        exit(CityChennaiLbl);
    end;

    procedure GetCityDresdenLbl(): Text[30]
    begin
        exit(CityDresdenLbl);
    end;

    procedure GetCityFrankfurtLbl(): Text[30]
    begin
        exit(CityFrankfurtLbl);
    end;

    procedure GetCityFrankfurtMainLbl(): Text[30]
    begin
        exit(CityFrankfurtMainLbl);
    end;

    procedure GetCityHalleLbl(): Text[30]
    begin
        exit(CityHalleLbl);
    end;

    procedure GetCityHamburgLbl(): Text[30]
    begin
        exit(CityHamburgLbl);
    end;

    procedure GetCityIstanbulLbl(): Text[30]
    begin
        exit(CityIstanbulLbl);
    end;

    procedure GetCityLeipzigLbl(): Text[30]
    begin
        exit(CityLeipzigLbl);
    end;

    procedure GetCityShanghaiLbl(): Text[30]
    begin
        exit(CityShanghaiLbl);
    end;

    // Special Address2 Labels

    procedure GetCityStuttgartLbl(): Text[30]
    begin
        exit(CityStuttgartLbl);
    end;

    procedure GetDarmstadtLbl(): Text[30]
    begin
        exit(DarmstadtLbl);
    end;

    procedure GetDresdenLbl(): Text[30]
    begin
        exit(DresdenLbl);
    end;

    procedure GetDubaiLbl(): Text[100]
    begin
        exit(DubaiLbl);
    end;

    procedure GetFrankfurtAmMainLbl(): Text[100]
    begin
        exit(FrankfurtAmMainLbl);
    end;

    procedure GetHalleSaaleLbl(): Text[30]
    begin
        exit(HalleSaaleLbl);
    end;

    procedure GetHamburgLbl(): Text[100]
    begin
        exit(HamburgLbl);
    end;

    procedure GetHeidelbergLbl(): Text[30]
    begin
        exit(HeidelbergLbl);
    end;

    procedure GetHongKongLbl(): Text[100]
    begin
        exit(HongKongLbl);
    end;

    procedure GetIstanbulLbl(): Text[100]
    begin
        exit(IstanbulLbl);
    end;

    procedure GetKolnLbl(): Text[30]
    begin
        exit(KolnLbl);
    end;

    procedure GetLeipzigLbl(): Text[30]
    begin
        exit(LeipzigLbl);
    end;

    procedure GetMunichLbl(): Text[30]
    begin
        exit(MunichLbl);
    end;

    procedure GetMunsterLbl(): Text[30]
    begin
        exit(MunsterLbl);
    end;

    procedure GetNingboLbl(): Text[100]
    begin
        exit(NingboLbl);
    end;

    procedure GetOldenburgLbl(): Text[30]
    begin
        exit(OldenburgLbl);
    end;

    procedure GetRotterdamLbl(): Text[100]
    begin
        exit(RotterdamLbl);
    end;

    procedure GetShanghaiLbl(): Text[100]
    begin
        exit(ShanghaiLbl);
    end;

    procedure GetStuttgartLbl(): Text[30]
    begin
        exit(StuttgartLbl);
    end;

    procedure GetViennaLbl(): Text[30]
    begin
        exit(ViennaLbl);
    end;

    // === Entry/Exit Point City Getters ===

    procedure GetAbuDhabiLbl(): Text[100]
    begin
        exit(AbuDhabiLbl);
    end;

    procedure GetAlexandriaLbl(): Text[100]
    begin
        exit(AlexandriaLbl);
    end;

    procedure GetAlgecirasLbl(): Text[100]
    begin
        exit(AlgecirasLbl);
    end;

    procedure GetAntwerpLbl(): Text[100]
    begin
        exit(AntwerpLbl);
    end;

    procedure GetAqabaLbl(): Text[100]
    begin
        exit(AqabaLbl);
    end;

    procedure GetAucklandLbl(): Text[100]
    begin
        exit(AucklandLbl);
    end;

    procedure GetBahrainLbl(): Text[100]
    begin
        exit(BahrainLbl);
    end;

    procedure GetBalboaLbl(): Text[100]
    begin
        exit(BalboaLbl);
    end;

    procedure GetBangkokLbl(): Text[100]
    begin
        exit(BangkokLbl);
    end;

    procedure GetBarcelonaLbl(): Text[100]
    begin
        exit(BarcelonaLbl);
    end;

    procedure GetBeirutLbl(): Text[100]
    begin
        exit(BeirutLbl);
    end;

    procedure GetBremerhavenLbl(): Text[100]
    begin
        exit(BremerhavenLbl);
    end;

    procedure GetBrisbaneLbl(): Text[100]
    begin
        exit(BrisbaneLbl);
    end;

    procedure GetBuenosAiresLbl(): Text[100]
    begin
        exit(BuenosAiresLbl);
    end;

    procedure GetBusanLbl(): Text[100]
    begin
        exit(BusanLbl);
    end;

    procedure GetCallaoLbl(): Text[100]
    begin
        exit(CallaoLbl);
    end;

    procedure GetCapeTownLbl(): Text[100]
    begin
        exit(CapeTownLbl);
    end;

    procedure GetCartagenaLbl(): Text[100]
    begin
        exit(CartagenaLbl);
    end;

    procedure GetCasablancaLbl(): Text[100]
    begin
        exit(CasablancaLbl);
    end;

    procedure GetCharlestonLbl(): Text[100]
    begin
        exit(CharlestonLbl);
    end;

    procedure GetColomboLbl(): Text[100]
    begin
        exit(ColomboLbl);
    end;

    procedure GetCopenhagenLbl(): Text[100]
    begin
        exit(CopenhagenLbl);
    end;

    procedure GetDarEsSalaamLbl(): Text[100]
    begin
        exit(DarEsSalaamLbl);
    end;

    procedure GetDhakaLbl(): Text[100]
    begin
        exit(DhakaLbl);
    end;

    procedure GetDjiboutiLbl(): Text[100]
    begin
        exit(DjiboutiLbl);
    end;

    procedure GetDohaLbl(): Text[100]
    begin
        exit(DohaLbl);
    end;

    procedure GetDurbanLbl(): Text[100]
    begin
        exit(DurbanLbl);
    end;

    procedure GetFelixstoweLbl(): Text[100]
    begin
        exit(FelixstoweLbl);
    end;

    procedure GetFremantleLbl(): Text[100]
    begin
        exit(FremantleLbl);
    end;

    procedure GetGdanskLbl(): Text[100]
    begin
        exit(GdanskLbl);
    end;

    procedure GetGenoaLbl(): Text[100]
    begin
        exit(GenoaLbl);
    end;

    procedure GetGioiaTauroLbl(): Text[100]
    begin
        exit(GioiaTauroLbl);
    end;

    procedure GetGothenburgLbl(): Text[100]
    begin
        exit(GothenburgLbl);
    end;

    procedure GetGuangzhouLbl(): Text[100]
    begin
        exit(GuangzhouLbl);
    end;

    procedure GetGuayaquilLbl(): Text[100]
    begin
        exit(GuayaquilLbl);
    end;

    procedure GetHaifaLbl(): Text[100]
    begin
        exit(HaifaLbl);
    end;

    procedure GetHaiPhongLbl(): Text[100]
    begin
        exit(HaiPhongLbl);
    end;

    procedure GetHelsinkiLbl(): Text[100]
    begin
        exit(HelsinkiLbl);
    end;

    procedure GetHoChiMinhCityLbl(): Text[100]
    begin
        exit(HoChiMinhCityLbl);
    end;

    procedure GetHoustonLbl(): Text[100]
    begin
        exit(HoustonLbl);
    end;

    procedure GetJakartaLbl(): Text[100]
    begin
        exit(JakartaLbl);
    end;

    procedure GetJeddahLbl(): Text[100]
    begin
        exit(JeddahLbl);
    end;

    procedure GetKaohsiungLbl(): Text[100]
    begin
        exit(KaohsiungLbl);
    end;

    procedure GetKarachiLbl(): Text[100]
    begin
        exit(KarachiLbl);
    end;

    procedure GetKeelungLbl(): Text[100]
    begin
        exit(KeelungLbl);
    end;

    procedure GetKingstonLbl(): Text[100]
    begin
        exit(KingstonLbl);
    end;

    procedure GetKolkataLbl(): Text[100]
    begin
        exit(KolkataLbl);
    end;

    procedure GetKuwaitCityLbl(): Text[100]
    begin
        exit(KuwaitCityLbl);
    end;

    procedure GetLaemChabangLbl(): Text[100]
    begin
        exit(LaemChabangLbl);
    end;

    procedure GetLagosLbl(): Text[100]
    begin
        exit(LagosLbl);
    end;

    procedure GetLeHavreLbl(): Text[100]
    begin
        exit(LeHavreLbl);
    end;

    procedure GetLisbonLbl(): Text[100]
    begin
        exit(LisbonLbl);
    end;

    procedure GetLongBeachLbl(): Text[100]
    begin
        exit(LongBeachLbl);
    end;

    procedure GetLosAngelesLbl(): Text[100]
    begin
        exit(LosAngelesLbl);
    end;

    procedure GetManilaLbl(): Text[100]
    begin
        exit(ManilaLbl);
    end;

    procedure GetManzanilloMXLbl(): Text[100]
    begin
        exit(ManzanilloMXLbl);
    end;

    procedure GetMarseilleLbl(): Text[100]
    begin
        exit(MarseilleLbl);
    end;

    procedure GetMelbourneLbl(): Text[100]
    begin
        exit(MelbourneLbl);
    end;

    procedure GetMersinLbl(): Text[100]
    begin
        exit(MersinLbl);
    end;

    procedure GetMiamiLbl(): Text[100]
    begin
        exit(MiamiLbl);
    end;

    procedure GetMombasaLbl(): Text[100]
    begin
        exit(MombasaLbl);
    end;

    procedure GetMontrealLbl(): Text[100]
    begin
        exit(MontrealLbl);
    end;

    procedure GetMumbaiLbl(): Text[100]
    begin
        exit(MumbaiLbl);
    end;

    procedure GetMuscatLbl(): Text[100]
    begin
        exit(MuscatLbl);
    end;

    procedure GetNaplesLbl(): Text[100]
    begin
        exit(NaplesLbl);
    end;

    procedure GetNewYorkLbl(): Text[100]
    begin
        exit(NewYorkLbl);
    end;

    procedure GetOsloLbl(): Text[100]
    begin
        exit(OsloLbl);
    end;

    procedure GetPiraeusLbl(): Text[100]
    begin
        exit(PiraeusLbl);
    end;

    procedure GetPortKlangLbl(): Text[100]
    begin
        exit(PortKlangLbl);
    end;

    procedure GetPortSaidLbl(): Text[100]
    begin
        exit(PortSaidLbl);
    end;

    procedure GetQingdaoLbl(): Text[100]
    begin
        exit(QingdaoLbl);
    end;

    procedure GetRigaLbl(): Text[100]
    begin
        exit(RigaLbl);
    end;

    procedure GetSanJuanLbl(): Text[100]
    begin
        exit(SanJuanLbl);
    end;

    procedure GetSantosLbl(): Text[100]
    begin
        exit(SantosLbl);
    end;

    procedure GetSavannahLbl(): Text[100]
    begin
        exit(SavannahLbl);
    end;

    procedure GetSeattleLbl(): Text[100]
    begin
        exit(SeattleLbl);
    end;

    procedure GetShenzhenLbl(): Text[100]
    begin
        exit(ShenzhenLbl);
    end;

    procedure GetSingaporeLbl(): Text[100]
    begin
        exit(SingaporeLbl);
    end;

    procedure GetStPetersburgLbl(): Text[100]
    begin
        exit(StPetersburgLbl);
    end;

    procedure GetSydneyLbl(): Text[100]
    begin
        exit(SydneyLbl);
    end;

    procedure GetTangerMedLbl(): Text[100]
    begin
        exit(TangerMedLbl);
    end;

    procedure GetTanjungPelepasLbl(): Text[100]
    begin
        exit(TanjungPelepasLbl);
    end;

    procedure GetTaurangaLbl(): Text[100]
    begin
        exit(TaurangaLbl);
    end;

    procedure GetTianjinLbl(): Text[100]
    begin
        exit(TianjinLbl);
    end;

    procedure GetTokyoLbl(): Text[100]
    begin
        exit(TokyoLbl);
    end;

    procedure GetValenciaLbl(): Text[100]
    begin
        exit(ValenciaLbl);
    end;

    procedure GetValparaisoLbl(): Text[100]
    begin
        exit(ValparaisoLbl);
    end;

    procedure GetVancouverLbl(): Text[100]
    begin
        exit(VancouverLbl);
    end;

    procedure GetXiamenLbl(): Text[100]
    begin
        exit(XiamenLbl);
    end;

    procedure GetYokohamaLbl(): Text[100]
    begin
        exit(YokohamaLbl);
    end;


    // City Labels Procedures



    // === Post Codes ===

    procedure GetPostCode00000Tok(): Code[20]
    begin
        exit(PostCode00000Tok);
    end;

    procedure GetPostCode01067Tok(): Code[20]
    begin
        exit(PostCode01067Tok);
    end;

    procedure GetPostCode03131Tok(): Code[20]
    begin
        exit(PostCode03131Tok);
    end;

    procedure GetPostCode04109Tok(): Code[20]
    begin
        exit(PostCode04109Tok);
    end;

    procedure GetPostCode04158SpaceTok(): Code[20]
    begin
        exit(PostCode04158SpaceTok);
    end;

    procedure GetPostCode04159Tok(): Code[20]
    begin
        exit(PostCode04159Tok);
    end;

    procedure GetPostCode04179Tok(): Code[20]
    begin
        exit(PostCode04179Tok);
    end;

    procedure GetPostCode04228Tok(): Code[20]
    begin
        exit(PostCode04228Tok);
    end;

    // Address Label Procedures

    procedure GetPostCode04229Tok(): Code[20]
    begin
        exit(PostCode04229Tok);
    end;

    procedure GetPostCode04275SpaceTok(): Code[20]
    begin
        exit(PostCode04275SpaceTok);
    end;

    procedure GetPostCode04275Tok(): Code[20]
    begin
        exit(PostCode04275Tok);
    end;

    procedure GetPostCode04277SpaceTok(): Code[20]
    begin
        exit(PostCode04277SpaceTok);
    end;

    procedure GetPostCode04288Tok(): Code[20]
    begin
        exit(PostCode04288Tok);
    end;

    procedure GetPostCode04318SpaceTok(): Code[20]
    begin
        exit(PostCode04318SpaceTok);
    end;

    procedure GetPostCode04347SpaceTok(): Code[20]
    begin
        exit(PostCode04347SpaceTok);
    end;

    procedure GetPostCode06108Tok(): Code[20]
    begin
        exit(PostCode06108Tok);
    end;

    procedure GetPostCode09111Tok(): Code[20]
    begin
        exit(PostCode09111Tok);
    end;

    procedure GetPostCode09113SpaceTok(): Code[20]
    begin
        exit(PostCode09113SpaceTok);
    end;

    procedure GetPostCode09114SpaceTok(): Code[20]
    begin
        exit(PostCode09114SpaceTok);
    end;

    procedure GetPostCode09116SpaceTok(): Code[20]
    begin
        exit(PostCode09116SpaceTok);
    end;

    procedure GetPostCode09123SpaceTok(): Code[20]
    begin
        exit(PostCode09123SpaceTok);
    end;

    procedure GetPostCode09235SpaceTok(): Code[20]
    begin
        exit(PostCode09235SpaceTok);
    end;

    procedure GetPostCode09247SpaceTok(): Code[20]
    begin
        exit(PostCode09247SpaceTok);
    end;

    procedure GetPostCode10178Tok(): Code[20]
    begin
        exit(PostCode10178Tok);
    end;

    procedure GetPostCode10243Tok(): Code[20]
    begin
        exit(PostCode10243Tok);
    end;

    procedure GetPostCode10405Tok(): Code[20]
    begin
        exit(PostCode10405Tok);
    end;

    procedure GetPostCode10435Tok(): Code[20]
    begin
        exit(PostCode10435Tok);
    end;

    procedure GetPostCode10629Tok(): Code[20]
    begin
        exit(PostCode10629Tok);
    end;

    procedure GetPostCode10719Tok(): Code[20]
    begin
        exit(PostCode10719Tok);
    end;

    procedure GetPostCode10785Tok(): Code[20]
    begin
        exit(PostCode10785Tok);
    end;

    procedure GetPostCode10969Tok(): Code[20]
    begin
        exit(PostCode10969Tok);
    end;

    procedure GetPostCode110019Tok(): Code[20]
    begin
        exit(PostCode110019Tok);
    end;

    procedure GetPostCode110020Tok(): Code[20]
    begin
        exit(PostCode110020Tok);
    end;

    procedure GetPostCode110092Tok(): Code[20]
    begin
        exit(PostCode110092Tok);
    end;

    procedure GetPostCode1100Tok(): Code[20]
    begin
        exit(PostCode1100Tok);
    end;

    procedure GetPostCode12043Tok(): Code[20]
    begin
        exit(PostCode12043Tok);
    end;

    procedure GetPostCode1230Tok(): Code[20]
    begin
        exit(PostCode1230Tok);
    end;

    procedure GetPostCode1330Tok(): Code[20]
    begin
        exit(PostCode1330Tok);
    end;

    procedure GetPostCode20095Tok(): Code[20]
    begin
        exit(PostCode20095Tok);
    end;

    procedure GetPostCode20144Tok(): Code[20]
    begin
        exit(PostCode20144Tok);
    end;

    procedure GetPostCode20251Tok(): Code[20]
    begin
        exit(PostCode20251Tok);
    end;

    procedure GetPostCode20354Tok(): Code[20]
    begin
        exit(PostCode20354Tok);
    end;

    procedure GetPostCode20457Tok(): Code[20]
    begin
        exit(PostCode20457Tok);
    end;

    procedure GetPostCode31011Tok(): Code[20]
    begin
        exit(PostCode31011Tok);
    end;

    procedure GetPostCode314400Tok(): Code[20]
    begin
        exit(PostCode314400Tok);
    end;

    procedure GetPostCode34540Tok(): Code[20]
    begin
        exit(PostCode34540Tok);
    end;

    procedure GetPostCode39100Tok(): Code[20]
    begin
        exit(PostCode39100Tok);
    end;

    procedure GetPostCode45128Tok(): Code[20]
    begin
        exit(PostCode45128Tok);
    end;

    procedure GetPostCode45130Tok(): Code[20]
    begin
        exit(PostCode45130Tok);
    end;

    procedure GetPostCode45219Tok(): Code[20]
    begin
        exit(PostCode45219Tok);
    end;

    procedure GetPostCode45307Tok(): Code[20]
    begin
        exit(PostCode45307Tok);
    end;

    procedure GetPostCode45476Tok(): Code[20]
    begin
        exit(PostCode45476Tok);
    end;

    procedure GetPostCode48143Tok(): Code[20]
    begin
        exit(PostCode48143Tok);
    end;

    procedure GetPostCode50667Tok(): Code[20]
    begin
        exit(PostCode50667Tok);
    end;

    procedure GetPostCode50672Tok(): Code[20]
    begin
        exit(PostCode50672Tok);
    end;

    procedure GetPostCode50823Tok(): Code[20]
    begin
        exit(PostCode50823Tok);
    end;

    procedure GetPostCode50931Tok(): Code[20]
    begin
        exit(PostCode50931Tok);
    end;

    procedure GetPostCode51105Tok(): Code[20]
    begin
        exit(PostCode51105Tok);
    end;

    procedure GetPostCode51310Tok(): Code[20]
    begin
        exit(PostCode51310Tok);
    end;

    procedure GetPostCode59013Tok(): Code[20]
    begin
        exit(PostCode59013Tok);
    end;

    procedure GetPostCode600001Tok(): Code[20]
    begin
        exit(PostCode600001Tok);
    end;

    procedure GetPostCode6331Tok(): Code[20]
    begin
        exit(PostCode6331Tok);
    end;

    procedure GetPostCode71063Tok(): Code[20]
    begin
        exit(PostCode71063Tok);
    end;

    procedure GetPostCode71065Tok(): Code[20]
    begin
        exit(PostCode71065Tok);
    end;

    procedure GetPostCode7600Tok(): Code[20]
    begin
        exit(PostCode7600Tok);
    end;

    procedure GetPostCode785641Tok(): Code[20]
    begin
        exit(PostCode785641Tok);
    end;

    procedure GetPostCode80336Tok(): Code[20]
    begin
        exit(PostCode80336Tok);
    end;

    procedure GetPostCode80539Tok(): Code[20]
    begin
        exit(PostCode80539Tok);
    end;

    procedure GetPostCode80798Tok(): Code[20]
    begin
        exit(PostCode80798Tok);
    end;

    procedure GetPostCode80802Tok(): Code[20]
    begin
        exit(PostCode80802Tok);
    end;

    procedure GetPostCode80997Tok(): Code[20]
    begin
        exit(PostCode80997Tok);
    end;

    procedure GetPostCode81243Tok(): Code[20]
    begin
        exit(PostCode81243Tok);
    end;

    procedure GetPostCode81667Tok(): Code[20]
    begin
        exit(PostCode81667Tok);
    end;

    procedure GetPostCode99084SpaceTok(): Code[20]
    begin
        exit(PostCode99084SpaceTok);
    end;

    procedure GetPostCode99085SpaceTok(): Code[20]
    begin
        exit(PostCode99085SpaceTok);
    end;

    procedure GetPostCode99089SpaceTok(): Code[20]
    begin
        exit(PostCode99089SpaceTok);
    end;

    procedure GetPostCode99094SpaceTok(): Code[20]
    begin
        exit(PostCode99094SpaceTok);
    end;

    procedure GetPostCode99096SpaceTok(): Code[20]
    begin
        exit(PostCode99096SpaceTok);
    end;

    procedure GetPostCodeA4101Tok(): Code[20]
    begin
        exit(PostCodeA4101Tok);
    end;

    procedure GetPostCodeA8020Tok(): Code[20]
    begin
        exit(PostCodeA8020Tok);
    end;

    procedure GetPostCodeAT6330Tok(): Code[20]
    begin
        exit(PostCodeAT6330Tok);
    end;

    procedure GetPostCodeBE2880Tok(): Code[20]
    begin
        exit(PostCodeBE2880Tok);
    end;

    procedure GetPostCodeCH6877Tok(): Code[20]
    begin
        exit(PostCodeCH6877Tok);
    end;

    procedure GetPostCodeCH75Tok(): Code[20]
    begin
        exit(PostCodeCH75Tok);
    end;

    procedure GetPostCodeMarktplatz27Tok(): Code[20]
    begin
        exit(PostCodeMarktplatz27Tok);
    end;

    procedure GetPostCodeNum01069Tok(): Code[20]
    begin
        exit(PostCodeNum01069Tok);
    end;

    procedure GetPostCodeNum04109Tok(): Code[20]
    begin
        exit(PostCodeNum04109Tok);
    end;

    procedure GetPostCodeNum04228Tok(): Code[20]
    begin
        exit(PostCodeNum04228Tok);
    end;

    procedure GetPostCodeNum04315Tok(): Code[20]
    begin
        exit(PostCodeNum04315Tok);
    end;

    procedure GetPostCodeNum06108Tok(): Code[20]
    begin
        exit(PostCodeNum06108Tok);
    end;

    procedure GetPostCodeNum10115Tok(): Code[20]
    begin
        exit(PostCodeNum10115Tok);
    end;

    procedure GetPostCodeNum10967Tok(): Code[20]
    begin
        exit(PostCodeNum10967Tok);
    end;

    procedure GetPostCodeNum12163Tok(): Code[20]
    begin
        exit(PostCodeNum12163Tok);
    end;

    procedure GetPostCodeNum12345Tok(): Code[20]
    begin
        exit(PostCodeNum12345Tok);
    end;

    procedure GetPostCodeNum20095Tok(): Code[20]
    begin
        exit(PostCodeNum20095Tok);
    end;

    procedure GetPostCodeNum20457Tok(): Code[20]
    begin
        exit(PostCodeNum20457Tok);
    end;

    procedure GetPostCodeNum2100Tok(): Code[20]
    begin
        exit(PostCodeNum2100Tok);
    end;

    procedure GetPostCodeNum21073Tok(): Code[20]
    begin
        exit(PostCodeNum21073Tok);
    end;

    procedure GetPostCodeNum22041Tok(): Code[20]
    begin
        exit(PostCodeNum22041Tok);
    end;

    procedure GetPostCodeNum23552Tok(): Code[20]
    begin
        exit(PostCodeNum23552Tok);
    end;

    procedure GetPostCodeNum28195Tok(): Code[20]
    begin
        exit(PostCodeNum28195Tok);
    end;

    procedure GetPostCodeNum33602Tok(): Code[20]
    begin
        exit(PostCodeNum33602Tok);
    end;

    procedure GetPostCodeNum35390Tok(): Code[20]
    begin
        exit(PostCodeNum35390Tok);
    end;

    procedure GetPostCodeNum37073Tok(): Code[20]
    begin
        exit(PostCodeNum37073Tok);
    end;

    procedure GetPostCodeNum39104Tok(): Code[20]
    begin
        exit(PostCodeNum39104Tok);
    end;

    procedure GetPostCodeNum4020Tok(): Code[20]
    begin
        exit(PostCodeNum4020Tok);
    end;

    procedure GetPostCodeNum40211Tok(): Code[20]
    begin
        exit(PostCodeNum40211Tok);
    end;

    procedure GetPostCodeNum40212Tok(): Code[20]
    begin
        exit(PostCodeNum40212Tok);
    end;

    procedure GetPostCodeNum40764Tok(): Code[20]
    begin
        exit(PostCodeNum40764Tok);
    end;

    procedure GetPostCodeNum44137Tok(): Code[20]
    begin
        exit(PostCodeNum44137Tok);
    end;

    procedure GetPostCodeNum45127Tok(): Code[20]
    begin
        exit(PostCodeNum45127Tok);
    end;

    procedure GetPostCodeNum45133Tok(): Code[20]
    begin
        exit(PostCodeNum45133Tok);
    end;

    procedure GetPostCodeNum48143Tok(): Code[20]
    begin
        exit(PostCodeNum48143Tok);
    end;

    procedure GetPostCodeNum49293Tok(): Code[20]
    begin
        exit(PostCodeNum49293Tok);
    end;

    procedure GetPostCodeNum5020Tok(): Code[20]
    begin
        exit(PostCodeNum5020Tok);
    end;

    procedure GetPostCodeNum50667Tok(): Code[20]
    begin
        exit(PostCodeNum50667Tok);
    end;

    procedure GetPostCodeNum54290Tok(): Code[20]
    begin
        exit(PostCodeNum54290Tok);
    end;

    procedure GetPostCodeNum6020Tok(): Code[20]
    begin
        exit(PostCodeNum6020Tok);
    end;

    procedure GetPostCodeNum60311Tok(): Code[20]
    begin
        exit(PostCodeNum60311Tok);
    end;

    procedure GetPostCodeNum60313Tok(): Code[20]
    begin
        exit(PostCodeNum60313Tok);
    end;

    procedure GetPostCodeNum65183Tok(): Code[20]
    begin
        exit(PostCodeNum65183Tok);
    end;

    procedure GetPostCodeNum66111Tok(): Code[20]
    begin
        exit(PostCodeNum66111Tok);
    end;

    procedure GetPostCodeNum70173Tok(): Code[20]
    begin
        exit(PostCodeNum70173Tok);
    end;

    procedure GetPostCodeNum76133Tok(): Code[20]
    begin
        exit(PostCodeNum76133Tok);
    end;

    procedure GetPostCodeNum77652Tok(): Code[20]
    begin
        exit(PostCodeNum77652Tok);
    end;

    procedure GetPostCodeNum80331Tok(): Code[20]
    begin
        exit(PostCodeNum80331Tok);
    end;

    procedure GetPostCodeNum81243Tok(): Code[20]
    begin
        exit(PostCodeNum81243Tok);
    end;

    procedure GetPostCodeNum83022Tok(): Code[20]
    begin
        exit(PostCodeNum83022Tok);
    end;

    procedure GetPostCodeNum86150Tok(): Code[20]
    begin
        exit(PostCodeNum86150Tok);
    end;

    procedure GetPostCodeNum90402Tok(): Code[20]
    begin
        exit(PostCodeNum90402Tok);
    end;

    procedure GetPostCodeNum97070Tok(): Code[20]
    begin
        exit(PostCodeNum97070Tok);
    end;

    procedure GetPostCodeNum98765Tok(): Code[20]
    begin
        exit(PostCodeNum98765Tok);
    end;

    // === Streets ===

    procedure GetAddress1467ARoadNo13Tok(): Text[100]
    begin
        exit(Address1467ARoadNo13Tok);
    end;

    procedure GetAddress2GalileiStraat10Lbl(): Text[50]
    begin
        exit(Address2GalileiStraat10Lbl);
    end;

    procedure GetAddress2GutenbergPlatz6Lbl(): Text[50]
    begin
        exit(Address2GutenbergPlatz6Lbl);
    end;

    procedure GetAddress2HaidanDistrictLbl(): Text[50]
    begin
        exit(Address2HaidanDistrictLbl);
    end;

    procedure GetAddress2MuradiaRoadModelTownLbl(): Text[50]
    begin
        exit(Address2MuradiaRoadModelTownLbl);
    end;

    // Getter procedures for Addresses

    procedure GetAddress2SchoenHauserAllee18Lbl(): Text[50]
    begin
        exit(Address2SchoenHauserAllee18Lbl);
    end;

    procedure GetAddress2ShennanRoadLbl(): Text[50]
    begin
        exit(Address2ShennanRoadLbl);
    end;

    procedure GetAddressAeussereZwickauerStr41Lbl(): Text[100]
    begin
        exit(AddressAeussereZwickauerStr41Lbl);
    end;

    procedure GetAddressAlexanderplatz15Tok(): Text[100]
    begin
        exit(AddressAlexanderplatz15Tok);
    end;

    procedure GetAddressAugustBebelStrae201Lbl(): Text[100]
    begin
        exit(AddressAugustBebelStrae201Lbl);
    end;

    procedure GetAddressAugustBebelStrasseTok(): Text[100]
    begin
        exit(AddressAugustBebelStrasseTok);
    end;

    procedure GetAddressBachstrae123Lbl(): Text[100]
    begin
        exit(AddressBachstrae123Lbl);
    end;

    procedure GetAddressBachstrasse21Tok(): Text[100]
    begin
        exit(AddressBachstrasse21Tok);
    end;

    procedure GetAddressBadenWrttembergstrasse101Lbl(): Text[100]
    begin
        exit(AddressBadenWrttembergstrasse101Lbl);
    end;

    procedure GetAddressBahnhofstrasse971Lbl(): Text[100]
    begin
        exit(AddressBahnhofstrasse971Lbl);
    end;

    procedure GetAddressBaishiqiaoRoadTok(): Text[100]
    begin
        exit(AddressBaishiqiaoRoadTok);
    end;

    procedure GetAddressBeethovenstrae22Lbl(): Text[100]
    begin
        exit(AddressBeethovenstrae22Lbl);
    end;

    procedure GetAddressBeethovenstrasse11Tok(): Text[100]
    begin
        exit(AddressBeethovenstrasse11Tok);
    end;

    procedure GetAddressBeethovenstrasse22Tok(): Text[100]
    begin
        exit(AddressBeethovenstrasse22Tok);
    end;

    procedure GetAddressBeethovenweg16Tok(): Text[100]
    begin
        exit(AddressBeethovenweg16Tok);
    end;

    procedure GetAddressBeethovenweg28Tok(): Text[100]
    begin
        exit(AddressBeethovenweg28Tok);
    end;

    procedure GetAddressBergstrae42Lbl(): Text[100]
    begin
        exit(AddressBergstrae42Lbl);
    end;

    procedure GetAddressBergstrae78Lbl(): Text[100]
    begin
        exit(AddressBergstrae78Lbl);
    end;

    procedure GetAddressBismarckplatz3Tok(): Text[100]
    begin
        exit(AddressBismarckplatz3Tok);
    end;

    procedure GetAddressBismarckstrae4cLbl(): Text[100]
    begin
        exit(AddressBismarckstrae4cLbl);
    end;

    procedure GetAddressBonnerplatz4Lbl(): Text[100]
    begin
        exit(AddressBonnerplatz4Lbl);
    end;

    procedure GetAddressBrckenstrae6Lbl(): Text[100]
    begin
        exit(AddressBrckenstrae6Lbl);
    end;

    procedure GetAddressBrgerplatz122Lbl(): Text[100]
    begin
        exit(AddressBrgerplatz122Lbl);
    end;

    procedure GetAddressBrgerstrae85Lbl(): Text[100]
    begin
        exit(AddressBrgerstrae85Lbl);
    end;

    procedure GetAddressBuchungsweg2Tok(): Text[100]
    begin
        exit(AddressBuchungsweg2Tok);
    end;

    procedure GetAddressBuergerplatz12Tok(): Text[100]
    begin
        exit(AddressBuergerplatz12Tok);
    end;

    procedure GetAddressBuergerplatz17Tok(): Text[100]
    begin
        exit(AddressBuergerplatz17Tok);
    end;

    procedure GetAddressBuergerstrasse8Tok(): Text[100]
    begin
        exit(AddressBuergerstrasse8Tok);
    end;

    procedure GetAddressBuergerweg18Tok(): Text[100]
    begin
        exit(AddressBuergerweg18Tok);
    end;

    procedure GetAddressChemnitzerplatz27Lbl(): Text[100]
    begin
        exit(AddressChemnitzerplatz27Lbl);
    end;

    procedure GetAddressConstructionBuildingTok(): Text[100]
    begin
        exit(AddressConstructionBuildingTok);
    end;

    procedure GetAddressDarHouseJinnahStreetTok(): Text[100]
    begin
        exit(AddressDarHouseJinnahStreetTok);
    end;

    procedure GetAddressDorfstrae38Lbl(): Text[100]
    begin
        exit(AddressDorfstrae38Lbl);
    end;

    procedure GetAddressDortmundplatz15Lbl(): Text[100]
    begin
        exit(AddressDortmundplatz15Lbl);
    end;

    procedure GetAddressEdelsteinweg22Lbl(): Text[100]
    begin
        exit(AddressEdelsteinweg22Lbl);
    end;

    procedure GetAddressEgerlandstr1Lbl(): Text[100]
    begin
        exit(AddressEgerlandstr1Lbl);
    end;

    procedure GetAddressEinsteinstrae30Lbl(): Text[100]
    begin
        exit(AddressEinsteinstrae30Lbl);
    end;

    procedure GetAddressEleganzstrae15Lbl(): Text[100]
    begin
        exit(AddressEleganzstrae15Lbl);
    end;

    procedure GetAddressElisabethinergasse22Tok(): Text[100]
    begin
        exit(AddressElisabethinergasse22Tok);
    end;

    procedure GetAddressEmslandallee77Lbl(): Text[100]
    begin
        exit(AddressEmslandallee77Lbl);
    end;

    procedure GetAddressFeldweg2Lbl(): Text[100]
    begin
        exit(AddressFeldweg2Lbl);
    end;

    procedure GetAddressFriedenstrae33Lbl(): Text[100]
    begin
        exit(AddressFriedenstrae33Lbl);
    end;

    procedure GetAddressFriedrichstrasse28Tok(): Text[100]
    begin
        exit(AddressFriedrichstrasse28Tok);
    end;

    procedure GetAddressGartenstrae3Lbl(): Text[100]
    begin
        exit(AddressGartenstrae3Lbl);
    end;

    procedure GetAddressGeorgSchumannStrae101Lbl(): Text[100]
    begin
        exit(AddressGeorgSchumannStrae101Lbl);
    end;

    procedure GetAddressGeorgSchumannStrasse150Tok(): Text[100]
    begin
        exit(AddressGeorgSchumannStrasse150Tok);
    end;

    procedure GetAddressGeorgSchwarzStrae789Lbl(): Text[100]
    begin
        exit(AddressGeorgSchwarzStrae789Lbl);
    end;

    procedure GetAddressGeorgSchwarzStrasse140Tok(): Text[100]
    begin
        exit(AddressGeorgSchwarzStrasse140Tok);
    end;

    procedure GetAddressGoetheallee33Tok(): Text[100]
    begin
        exit(AddressGoetheallee33Tok);
    end;

    procedure GetAddressGoetheplatz157Lbl(): Text[100]
    begin
        exit(AddressGoetheplatz157Lbl);
    end;

    procedure GetAddressGoetheplatz15Tok(): Text[100]
    begin
        exit(AddressGoetheplatz15Tok);
    end;

    procedure GetAddressGoetheplatz30Lbl(): Text[100]
    begin
        exit(AddressGoetheplatz30Lbl);
    end;

    procedure GetAddressGoetheplatz3Tok(): Text[100]
    begin
        exit(AddressGoetheplatz3Tok);
    end;

    procedure GetAddressGoethestrasse19Tok(): Text[100]
    begin
        exit(AddressGoethestrasse19Tok);
    end;

    procedure GetAddressGoethestrasse25Tok(): Text[100]
    begin
        exit(AddressGoethestrasse25Tok);
    end;

    procedure GetAddressGrneStraе99Lbl(): Text[100]
    begin
        exit(AddressGrneStraе99Lbl);
    end;

    procedure GetAddressGutenbergplatz6Tok(): Text[100]
    begin
        exit(AddressGutenbergplatz6Tok);
    end;

    procedure GetAddressGutenbergstrasse5Tok(): Text[100]
    begin
        exit(AddressGutenbergstrasse5Tok);
    end;

    procedure GetAddressGutenbergweg6Tok(): Text[100]
    begin
        exit(AddressGutenbergweg6Tok);
    end;

    procedure GetAddressGutenbergweg9Tok(): Text[100]
    begin
        exit(AddressGutenbergweg9Tok);
    end;

    procedure GetAddressHauptstr17aLbl(): Text[100]
    begin
        exit(AddressHauptstr17aLbl);
    end;

    procedure GetAddressHauptstrae1Lbl(): Text[100]
    begin
        exit(AddressHauptstrae1Lbl);
    end;

    procedure GetAddressHauptstrae5Lbl(): Text[100]
    begin
        exit(AddressHauptstrae5Lbl);
    end;

    procedure GetAddressHauptstrasse15Tok(): Text[100]
    begin
        exit(AddressHauptstrasse15Tok);
    end;

    procedure GetAddressHauptstrasseTok(): Text[100]
    begin
        exit(AddressHauptstrasseTok);
    end;

    procedure GetAddressHavelallee128Lbl(): Text[100]
    begin
        exit(AddressHavelallee128Lbl);
    end;

    procedure GetAddressHerrmannplatz1Lbl(): Text[100]
    begin
        exit(AddressHerrmannplatz1Lbl);
    end;

    procedure GetAddressHerrmanplatz7Lbl(): Text[100]
    begin
        exit(AddressHerrmanplatz7Lbl);
    end;

    procedure GetAddressHessenweg6Lbl(): Text[100]
    begin
        exit(AddressHessenweg6Lbl);
    end;

    procedure GetAddressHintergasse12Lbl(): Text[100]
    begin
        exit(AddressHintergasse12Lbl);
    end;

    procedure GetAddressHohenstaufenstrasse27Tok(): Text[100]
    begin
        exit(AddressHohenstaufenstrasse27Tok);
    end;

    procedure GetAddressHolstenstr63Lbl(): Text[100]
    begin
        exit(AddressHolstenstr63Lbl);
    end;

    procedure GetAddressHouse36Road18Sector7Tok(): Text[100]
    begin
        exit(AddressHouse36Road18Sector7Tok);
    end;

    procedure GetAddressHumboldtstrasse11Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse11Tok);
    end;

    procedure GetAddressHumboldtstrasse14Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse14Tok);
    end;

    procedure GetAddressHumboldtstrasse32Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse32Tok);
    end;

    procedure GetAddressJlichplatz43Lbl(): Text[100]
    begin
        exit(AddressJlichplatz43Lbl);
    end;

    procedure GetAddressJuedenstr6Lbl(): Text[100]
    begin
        exit(AddressJuedenstr6Lbl);
    end;

    procedure GetAddressKarlLiebknechtStrae456Lbl(): Text[100]
    begin
        exit(AddressKarlLiebknechtStrae456Lbl);
    end;

    procedure GetAddressKarlLiebknechtStrasse141Tok(): Text[100]
    begin
        exit(AddressKarlLiebknechtStrasse141Tok);
    end;

    procedure GetAddressKarlMarxStrasse25Tok(): Text[100]
    begin
        exit(AddressKarlMarxStrasse25Tok);
    end;

    procedure GetAddressKielstrasse3Lbl(): Text[100]
    begin
        exit(AddressKielstrasse3Lbl);
    end;

    procedure GetAddressKirchenstr2Lbl(): Text[100]
    begin
        exit(AddressKirchenstr2Lbl);
    end;

    procedure GetAddressKirchstrae80Lbl(): Text[100]
    begin
        exit(AddressKirchstrae80Lbl);
    end;

    procedure GetAddressKnigstrae22Lbl(): Text[100]
    begin
        exit(AddressKnigstrae22Lbl);
    end;

    procedure GetAddressKruindersweg94Lbl(): Text[100]
    begin
        exit(AddressKruindersweg94Lbl);
    end;

    procedure GetAddressKurtEisnerStrae301Lbl(): Text[100]
    begin
        exit(AddressKurtEisnerStrae301Lbl);
    end;

    procedure GetAddressKurtEisnerStrasseTok(): Text[100]
    begin
        exit(AddressKurtEisnerStrasseTok);
    end;

    procedure GetAddressLadestr210Tok(): Text[100]
    begin
        exit(AddressLadestr210Tok);
    end;

    procedure GetAddressLahnplatz202Lbl(): Text[100]
    begin
        exit(AddressLahnplatz202Lbl);
    end;

    procedure GetAddressLessingstrae14Lbl(): Text[100]
    begin
        exit(AddressLessingstrae14Lbl);
    end;

    procedure GetAddressLindenstrae1Lbl(): Text[100]
    begin
        exit(AddressLindenstrae1Lbl);
    end;

    procedure GetAddressLudwigsburgerstrasse2Lbl(): Text[100]
    begin
        exit(AddressLudwigsburgerstrasse2Lbl);
    end;

    procedure GetAddressLutherallee12Tok(): Text[100]
    begin
        exit(AddressLutherallee12Tok);
    end;

    procedure GetAddressLutherplatz141Lbl(): Text[100]
    begin
        exit(AddressLutherplatz141Lbl);
    end;

    procedure GetAddressLutherplatz14Tok(): Text[100]
    begin
        exit(AddressLutherplatz14Tok);
    end;

    procedure GetAddressLutherplatz9Tok(): Text[100]
    begin
        exit(AddressLutherplatz9Tok);
    end;

    procedure GetAddressMagdeburgerplatz116Lbl(): Text[100]
    begin
        exit(AddressMagdeburgerplatz116Lbl);
    end;

    procedure GetAddressMannheimerweg147Lbl(): Text[100]
    begin
        exit(AddressMannheimerweg147Lbl);
    end;

    procedure GetAddressMarienstr14Lbl(): Text[100]
    begin
        exit(AddressMarienstr14Lbl);
    end;

    procedure GetAddressMarktplatz14Tok(): Text[100]
    begin
        exit(AddressMarktplatz14Tok);
    end;

    procedure GetAddressMarktstrae6aLbl(): Text[100]
    begin
        exit(AddressMarktstrae6aLbl);
    end;

    procedure GetAddressMhlenweg1501Lbl(): Text[100]
    begin
        exit(AddressMhlenweg1501Lbl);
    end;

    procedure GetAddressMnchnerstrasse404Lbl(): Text[100]
    begin
        exit(AddressMnchnerstrasse404Lbl);
    end;

    procedure GetAddressModestrae12Lbl(): Text[100]
    begin
        exit(AddressModestrae12Lbl);
    end;

    procedure GetAddressMozartstrasse8Tok(): Text[100]
    begin
        exit(AddressMozartstrasse8Tok);
    end;

    procedure GetAddressMozartweg14Tok(): Text[100]
    begin
        exit(AddressMozartweg14Tok);
    end;

    procedure GetAddressMozartweg20Tok(): Text[100]
    begin
        exit(AddressMozartweg20Tok);
    end;

    procedure GetAddressMozartweg24Lbl(): Text[100]
    begin
        exit(AddressMozartweg24Lbl);
    end;

    procedure GetAddressMozartweg5Lbl(): Text[100]
    begin
        exit(AddressMozartweg5Lbl);
    end;

    procedure GetAddressMusterstrae1Lbl(): Text[100]
    begin
        exit(AddressMusterstrae1Lbl);
    end;

    procedure GetAddressNeukllnerstrasse64Lbl(): Text[100]
    begin
        exit(AddressNeukllnerstrasse64Lbl);
    end;

    procedure GetAddressNeustrelitzplatz47Lbl(): Text[100]
    begin
        exit(AddressNeustrelitzplatz47Lbl);
    end;

    procedure GetAddressNum10GGlamourStrNFashionLbl(): Text[100]
    begin
        exit(AddressNum10GGlamourStrNFashionLbl);
    end;

    procedure GetAddressPaderbornerweg303Lbl(): Text[100]
    begin
        exit(AddressPaderbornerweg303Lbl);
    end;

    procedure GetAddressPoststrae123Lbl(): Text[100]
    begin
        exit(AddressPoststrae123Lbl);
    end;

    procedure GetAddressPrenzlauerAllee9Tok(): Text[100]
    begin
        exit(AddressPrenzlauerAllee9Tok);
    end;

    procedure GetAddressRheinlandweg46Lbl(): Text[100]
    begin
        exit(AddressRheinlandweg46Lbl);
    end;

    procedure GetAddressRingstrae54Lbl(): Text[100]
    begin
        exit(AddressRingstrae54Lbl);
    end;

    procedure GetAddressRosenheimerstrasse147Lbl(): Text[100]
    begin
        exit(AddressRosenheimerstrasse147Lbl);
    end;

    procedure GetAddressRosenstr25Lbl(): Text[100]
    begin
        exit(AddressRosenstr25Lbl);
    end;

    procedure GetAddressRosenstrae54Lbl(): Text[100]
    begin
        exit(AddressRosenstrae54Lbl);
    end;

    procedure GetAddressSalzburgerPlatz21CLbl(): Text[100]
    begin
        exit(AddressSalzburgerPlatz21CLbl);
    end;

    procedure GetAddressSamtweg7Lbl(): Text[100]
    begin
        exit(AddressSamtweg7Lbl);
    end;

    procedure GetAddressSchillerplatz7Tok(): Text[100]
    begin
        exit(AddressSchillerplatz7Tok);
    end;

    procedure GetAddressSchillerstrae7Lbl(): Text[100]
    begin
        exit(AddressSchillerstrae7Lbl);
    end;

    procedure GetAddressSchillerweg14Tok(): Text[100]
    begin
        exit(AddressSchillerweg14Tok);
    end;

    procedure GetAddressSchillerweg81Lbl(): Text[100]
    begin
        exit(AddressSchillerweg81Lbl);
    end;

    procedure GetAddressSchillerweg8Tok(): Text[100]
    begin
        exit(AddressSchillerweg8Tok);
    end;

    procedure GetAddressSchlossplatz14Tok(): Text[100]
    begin
        exit(AddressSchlossplatz14Tok);
    end;

    procedure GetAddressSchlossplatz22Tok(): Text[100]
    begin
        exit(AddressSchlossplatz22Tok);
    end;

    procedure GetAddressSchlossplatz9Tok(): Text[100]
    begin
        exit(AddressSchlossplatz9Tok);
    end;

    procedure GetAddressSchlossstr14Lbl(): Text[100]
    begin
        exit(AddressSchlossstr14Lbl);
    end;

    procedure GetAddressSchlossstrae37Lbl(): Text[100]
    begin
        exit(AddressSchlossstrae37Lbl);
    end;

    procedure GetAddressSchlossstrasse30Tok(): Text[100]
    begin
        exit(AddressSchlossstrasse30Tok);
    end;

    procedure GetAddressSchoenhauserAllee18Tok(): Text[100]
    begin
        exit(AddressSchoenhauserAllee18Tok);
    end;

    procedure GetAddressSchuhgasse3Lbl(): Text[100]
    begin
        exit(AddressSchuhgasse3Lbl);
    end;

    procedure GetAddressSchumannstrae6Lbl(): Text[100]
    begin
        exit(AddressSchumannstrae6Lbl);
    end;

    procedure GetAddressSirupminenstrasse3Tok(): Text[100]
    begin
        exit(AddressSirupminenstrasse3Tok);
    end;

    // International City Labels

    procedure GetAddressSpandauerStrasse7Tok(): Text[100]
    begin
        exit(AddressSpandauerStrasse7Tok);
    end;

    procedure GetAddressSportplatz10Lbl(): Text[100]
    begin
        exit(AddressSportplatz10Lbl);
    end;

    procedure GetAddressSteinstr11Lbl(): Text[100]
    begin
        exit(AddressSteinstr11Lbl);
    end;

    procedure GetAddressStrDerNationen62Tok(): Text[100]
    begin
        exit(AddressStrDerNationen62Tok);
    end;

    procedure GetAddressTalstrae3Lbl(): Text[100]
    begin
        exit(AddressTalstrae3Lbl);
    end;

    procedure GetAddressTalstrae4Lbl(): Text[100]
    begin
        exit(AddressTalstrae4Lbl);
    end;

    procedure GetAddressTextilweg8Lbl(): Text[100]
    begin
        exit(AddressTextilweg8Lbl);
    end;

    procedure GetAddressTiergartenstrasse12Tok(): Text[100]
    begin
        exit(AddressTiergartenstrasse12Tok);
    end;

    procedure GetAddressVeitscherstr5Lbl(): Text[100]
    begin
        exit(AddressVeitscherstr5Lbl);
    end;

    procedure GetAddressVogatsikouStr8Lbl(): Text[100]
    begin
        exit(AddressVogatsikouStr8Lbl);
    end;

    procedure GetAddressWaldweg35Lbl(): Text[100]
    begin
        exit(AddressWaldweg35Lbl);
    end;

    procedure GetAddressWarschauerStrasse33Tok(): Text[100]
    begin
        exit(AddressWarschauerStrasse33Tok);
    end;

    procedure GetAddressWeselplatz2Lbl(): Text[100]
    begin
        exit(AddressWeselplatz2Lbl);
    end;

    procedure GetAddressWettinerstrae181Lbl(): Text[100]
    begin
        exit(AddressWettinerstrae181Lbl);
    end;

    procedure GetAddressWettinerstrasse18Tok(): Text[100]
    begin
        exit(AddressWettinerstrasse18Tok);
    end;

    procedure GetAddressWettinerstrasse25Tok(): Text[100]
    begin
        exit(AddressWettinerstrasse25Tok);
    end;

    procedure GetAddressWettinerstrasse35Tok(): Text[100]
    begin
        exit(AddressWettinerstrasse35Tok);
    end;

    procedure GetAddressWilmersdorferStrasse14Tok(): Text[100]
    begin
        exit(AddressWilmersdorferStrasse14Tok);
    end;

    procedure GetAddressWrzburgerstrasse15Lbl(): Text[100]
    begin
        exit(AddressWrzburgerstrasse15Lbl);
    end;

    procedure GetAugustBebelStr201Lbl(): Text[100]
    begin
        exit(AugustBebelStr201Lbl);
    end;

    procedure GetBornaerStrTok(): Text[100]
    begin
        exit(BornaerStrTok);
    end;

    procedure GetKarlLiebknechtStr456Lbl(): Text[100]
    begin
        exit(KarlLiebknechtStr456Lbl);
    end;

    procedure GetKoppenstrasseTok(): Text[100]
    begin
        exit(KoppenstrasseTok);
    end;

    procedure GetMarktplatzTok(): Text[100]
    begin
        exit(MarktplatzTok);
    end;



    // === Countries ===

    procedure GetAddressSauerlandring2Lbl(): Text[100]
    begin
        exit(AddressSauerlandring2Lbl);
    end;

    procedure GetCityFriedlandLbl(): Text[30]
    begin
        exit(CityFriedlandLbl);
    end;



    // === Miscellaneous ===

    procedure GetAddress14339ShinIIBuildTok(): Text[100]
    begin
        exit(Address14339ShinIIBuildTok);
    end;

    procedure GetAddress22848JayangDongTok(): Text[100]
    begin
        exit(Address22848JayangDongTok);
    end;

    procedure GetAddress23AJinrunBuildingNo6019Tok(): Text[100]
    begin
        exit(Address23AJinrunBuildingNo6019Tok);
    end;

    procedure GetAddress26FloorHainingLbl(): Text[50]
    begin
        exit(Address26FloorHainingLbl);
    end;

    procedure GetAddress2AreaPhase1Lbl(): Text[50]
    begin
        exit(Address2AreaPhase1Lbl);
    end;

    procedure GetAddress2CVanKerckhovenLbl(): Text[50]
    begin
        exit(Address2CVanKerckhovenLbl);
    end;

    procedure GetAddress2GovindpuriLbl(): Text[50]
    begin
        exit(Address2GovindpuriLbl);
    end;

    procedure GetAddress2PlotNo46Sector78Lbl(): Text[50]
    begin
        exit(Address2PlotNo46Sector78Lbl);
    end;

    procedure GetAddress2Postfach104142Lbl(): Text[50]
    begin
        exit(Address2Postfach104142Lbl);
    end;

    procedure GetAddress2Postfach4524Lbl(): Text[50]
    begin
        exit(Address2Postfach4524Lbl);
    end;

    procedure GetAddress2SeongNamCityLbl(): Text[50]
    begin
        exit(Address2SeongNamCityLbl);
    end;

    procedure GetAddress2TanneryZoneKorangiLbl(): Text[50]
    begin
        exit(Address2TanneryZoneKorangiLbl);
    end;

    procedure GetAddress2UniversiteCad3741Lbl(): Text[50]
    begin
        exit(Address2UniversiteCad3741Lbl);
    end;

    procedure GetAddress2YalcinKoresCadLbl(): Text[50]
    begin
        exit(Address2YalcinKoresCadLbl);
    end;

    procedure GetAddress2YangJae2DongLbl(): Text[50]
    begin
        exit(Address2YangJae2DongLbl);
    end;

    procedure GetAddressA165PreetViharTok(): Text[100]
    begin
        exit(AddressA165PreetViharTok);
    end;

    procedure GetAddressA292OkhlaIndlTok(): Text[100]
    begin
        exit(AddressA292OkhlaIndlTok);
    end;

    procedure GetAddressBcsiu250Lbl(): Text[100]
    begin
        exit(AddressBcsiu250Lbl);
    end;

    procedure GetAddressCivicCenterTok(): Text[100]
    begin
        exit(AddressCivicCenterTok);
    end;

    procedure GetAddressDobongGuTok(): Text[100]
    begin
        exit(AddressDobongGuTok);
    end;

    procedure GetAddressFountainBusinessParkBuilding3Tok(): Text[100]
    begin
        exit(AddressFountainBusinessParkBuilding3Tok);
    end;

    procedure GetAddressGuenesliBaglarMahTok(): Text[100]
    begin
        exit(AddressGuenesliBaglarMahTok);
    end;

    procedure GetAddressHafenCity88Lbl(): Text[100]
    begin
        exit(AddressHafenCity88Lbl);
    end;

    procedure GetAddressHauptbahnhof1Lbl(): Text[100]
    begin
        exit(AddressHauptbahnhof1Lbl);
    end;

    procedure GetAddressHolsteinring12Lbl(): Text[100]
    begin
        exit(AddressHolsteinring12Lbl);
    end;

    procedure GetAddressHottingawei1aLbl(): Text[100]
    begin
        exit(AddressHottingawei1aLbl);
    end;

    procedure GetAddressImBoesch104Tok(): Text[100]
    begin
        exit(AddressImBoesch104Tok);
    end;

    procedure GetAddressImSommerfeld18Lbl(): Text[100]
    begin
        exit(AddressImSommerfeld18Lbl);
    end;

    procedure GetAddressJuriGagarinRing1Tok(): Text[100]
    begin
        exit(AddressJuriGagarinRing1Tok);
    end;

    procedure GetAddressKurfuerstendamm22Tok(): Text[100]
    begin
        exit(AddressKurfuerstendamm22Tok);
    end;

    procedure GetAddressMarkt5Lbl(): Text[100]
    begin
        exit(AddressMarkt5Lbl);
    end;

    procedure GetAddressMuehlenkamp48Lbl(): Text[100]
    begin
        exit(AddressMuehlenkamp48Lbl);
    end;

    procedure GetAddressNieuwestad93Lbl(): Text[100]
    begin
        exit(AddressNieuwestad93Lbl);
    end;

    procedure GetAddressPlazaAve1101Lbl(): Text[100]
    begin
        exit(AddressPlazaAve1101Lbl);
    end;

    procedure GetAddressPlot47Sector7ATok(): Text[100]
    begin
        exit(AddressPlot47Sector7ATok);
    end;

    procedure GetAddressPostfach106Tok(): Text[100]
    begin
        exit(AddressPostfach106Tok);
    end;

    procedure GetAddressPostfach1169Lbl(): Text[100]
    begin
        exit(AddressPostfach1169Lbl);
    end;

    procedure GetAddressPostfach49Tok(): Text[100]
    begin
        exit(AddressPostfach49Tok);
    end;

    procedure GetAddressPostfachPOBTok(): Text[100]
    begin
        exit(AddressPostfachPOBTok);
    end;

    procedure GetAddressPresovsko5Lbl(): Text[100]
    begin
        exit(AddressPresovsko5Lbl);
    end;

    procedure GetAddressReskaCesta14Tok(): Text[100]
    begin
        exit(AddressReskaCesta14Tok);
    end;

    procedure GetAddressRindermarkt8Lbl(): Text[100]
    begin
        exit(AddressRindermarkt8Lbl);
    end;

    procedure GetAddressSilkevej44Lbl(): Text[100]
    begin
        exit(AddressSilkevej44Lbl);
    end;

    procedure GetAddressTeypuraCrowkMubarikPuTok(): Text[100]
    begin
        exit(AddressTeypuraCrowkMubarikPuTok);
    end;

    procedure GetAddressTorvegade37Lbl(): Text[100]
    begin
        exit(AddressTorvegade37Lbl);
    end;

    procedure GetAddressVialeEFermi5Tok(): Text[100]
    begin
        exit(AddressVialeEFermi5Tok);
    end;

    procedure GetAddressViaNegrelli6Tok(): Text[100]
    begin
        exit(AddressViaNegrelli6Tok);
    end;

    procedure GetAddressViaRoma23Tok(): Text[100]
    begin
        exit(AddressViaRoma23Tok);
    end;

    procedure GetAddressViaSantApolonia32Tok(): Text[100]
    begin
        exit(AddressViaSantApolonia32Tok);
    end;

    procedure GetAddressXiguoTangnanTok(): Text[100]
    begin
        exit(AddressXiguoTangnanTok);
    end;

    procedure GetAddressXuangLu568Tok(): Text[100]
    begin
        exit(AddressXuangLu568Tok);
    end;

    procedure GetAddressYatapDongPundangKuTok(): Text[100]
    begin
        exit(AddressYatapDongPundangKuTok);
    end;

    procedure GetCityAlmeloLbl(): Text[30]
    begin
        exit(CityAlmeloLbl);
    end;

    procedure GetCityAnkhMorporkLbl(): Text[30]
    begin
        exit(CityAnkhMorporkLbl);
    end;

    procedure GetCityAscherslebenLbl(): Text[30]
    begin
        exit(CityAscherslebenLbl);
    end;

    procedure GetCityAsoloTVLbl(): Text[30]
    begin
        exit(CityAsoloTVLbl);
    end;

    procedure GetCityAthenLbl(): Text[30]
    begin
        exit(CityAthenLbl);
    end;

    procedure GetCityAugsburgLbl(): Text[30]
    begin
        exit(CityAugsburgLbl);
    end;

    procedure GetCityBeijingLbl(): Text[30]
    begin
        exit(CityBeijingLbl);
    end;

    procedure GetCityBielefeldLbl(): Text[30]
    begin
        exit(CityBielefeldLbl);
    end;

    procedure GetCityBornemLbl(): Text[30]
    begin
        exit(CityBornemLbl);
    end;

    procedure GetCityBornovaIzmirLbl(): Text[30]
    begin
        exit(CityBornovaIzmirLbl);
    end;

    procedure GetCityBozenBolzanoLbl(): Text[30]
    begin
        exit(CityBozenBolzanoLbl);
    end;

    procedure GetCityBrannenburgLbl(): Text[30]
    begin
        exit(CityBrannenburgLbl);
    end;

    procedure GetCityBremenLbl(): Text[30]
    begin
        exit(CityBremenLbl);
    end;

    procedure GetCityBrstadtLbl(): Text[30]
    begin
        exit(CityBrstadtLbl);
    end;

    procedure GetCityBuehlLbl(): Text[30]
    begin
        exit(CityBuehlLbl);
    end;

    procedure GetCityChemnitzLbl(): Text[30]
    begin
        exit(CityChemnitzLbl);
    end;

    procedure GetCityCLLeewardenLbl(): Text[30]
    begin
        exit(CityCLLeewardenLbl);
    end;

    procedure GetCityColdrerioLbl(): Text[30]
    begin
        exit(CityColdrerioLbl);
    end;

    procedure GetCityDarscheidLbl(): Text[30]
    begin
        exit(CityDarscheidLbl);
    end;

    procedure GetCityDhakaLbl(): Text[30]
    begin
        exit(CityDhakaLbl);
    end;

    procedure GetCityDornstadtLbl(): Text[30]
    begin
        exit(CityDornstadtLbl);
    end;

    procedure GetCityDortmundLbl(): Text[30]
    begin
        exit(CityDortmundLbl);
    end;

    procedure GetCityDsseldorfLbl(): Text[30]
    begin
        exit(CityDsseldorfLbl);
    end;

    procedure GetCityDuesseldorfLbl(): Text[30]
    begin
        exit(CityDuesseldorfLbl);
    end;

    procedure GetCityErfurtLbl(): Text[30]
    begin
        exit(CityErfurtLbl);
    end;

    procedure GetCityEsbjergLbl(): Text[30]
    begin
        exit(CityEsbjergLbl);
    end;

    procedure GetCityEssenLbl(): Text[30]
    begin
        exit(CityEssenLbl);
    end;

    procedure GetCityFeldkirchenDonauLbl(): Text[30]
    begin
        exit(CityFeldkirchenDonauLbl);
    end;

    procedure GetCityForchheimLbl(): Text[30]
    begin
        exit(CityForchheimLbl);
    end;

    procedure GetCityFuldaLbl(): Text[30]
    begin
        exit(CityFuldaLbl);
    end;

    procedure GetCityGelsenkirchenLbl(): Text[30]
    begin
        exit(CityGelsenkirchenLbl);
    end;

    procedure GetCityGieenLbl(): Text[30]
    begin
        exit(CityGieenLbl);
    end;

    procedure GetCityGiessenLbl(): Text[30]
    begin
        exit(CityGiessenLbl);
    end;

    procedure GetCityGlauchauLbl(): Text[30]
    begin
        exit(CityGlauchauLbl);
    end;

    procedure GetCityGoeppingenLbl(): Text[30]
    begin
        exit(CityGoeppingenLbl);
    end;

    procedure GetCityGoettingenLbl(): Text[30]
    begin
        exit(CityGoettingenLbl);
    end;

    procedure GetCityGrazLbl(): Text[30]
    begin
        exit(CityGrazLbl);
    end;

    procedure GetCityGttingenLbl(): Text[30]
    begin
        exit(CityGttingenLbl);
    end;

    procedure GetCityHammLbl(): Text[30]
    begin
        exit(CityHammLbl);
    end;

    procedure GetCityHomburgLbl(): Text[30]
    begin
        exit(CityHomburgLbl);
    end;

    procedure GetCityHunenbergLbl(): Text[30]
    begin
        exit(CityHunenbergLbl);
    end;

    procedure GetCityInnsbruckLbl(): Text[30]
    begin
        exit(CityInnsbruckLbl);
    end;

    procedure GetCityKaprunLbl(): Text[30]
    begin
        exit(CityKaprunLbl);
    end;

    procedure GetCityKarachiLbl(): Text[30]
    begin
        exit(CityKarachiLbl);
    end;

    procedure GetCityKarlsruheLbl(): Text[30]
    begin
        exit(CityKarlsruheLbl);
    end;

    procedure GetCityKbenhavnLbl(): Text[30]
    begin
        exit(CityKbenhavnLbl);
    end;

    procedure GetCityKenzingenLbl(): Text[30]
    begin
        exit(CityKenzingenLbl);
    end;

    procedure GetCityKlnLbl(): Text[30]
    begin
        exit(CityKocevjeLbl);
    end;

    procedure GetCityKrumbachLbl(): Text[30]
    begin
        exit(CityKrumbachLbl);
    end;

    procedure GetCityKufsteinLbl(): Text[30]
    begin
        exit(CityKufsteinLbl);
    end;

    procedure GetCityKyungkiDoLbl(): Text[30]
    begin
        exit(CityKyungkiDoLbl);
    end;

    procedure GetCityLahoreLbl(): Text[30]
    begin
        exit(CityLahoreLbl);
    end;

    procedure GetCityLangenfeldLbl(): Text[30]
    begin
        exit(CityLangenfeldLbl);
    end;

    procedure GetCityKocevjeLbl(): Text[30]
    begin
        exit(CityKocevjeLbl);
    end;

    procedure GetCityLangenLbl(): Text[30]
    begin
        exit(CityLangenLbl);
    end;

    procedure GetCityLbeckLbl(): Text[30]
    begin
        exit(CityLbeckLbl);
    end;

    procedure GetCityLichtenvoordeLbl(): Text[30]
    begin
        exit(CityLichtenvoordeLbl);
    end;

    procedure GetCityLinzLbl(): Text[30]
    begin
        exit(CityLinzLbl);
    end;

    procedure GetCityLondonW86NALbl(): Text[30]
    begin
        exit(CityLondonW86NALbl);
    end;

    procedure GetCityLuedinghausenLbl(): Text[30]
    begin
        exit(CityLuedinghausenLbl);
    end;

    procedure GetCityMaasmechelenLbl(): Text[30]
    begin
        exit(CityMaasmechelenLbl);
    end;

    procedure GetCityMagdeburgLbl(): Text[30]
    begin
        exit(CityMagdeburgLbl);
    end;

    procedure GetCityMitterdorfLbl(): Text[30]
    begin
        exit(CityMitterdorfLbl);
    end;

    procedure GetCityMnchenLbl(): Text[30]
    begin
        exit(CityMnchenLbl);
    end;

    procedure GetCityMnsterLbl(): Text[30]
    begin
        exit(CityMnsterLbl);
    end;

    procedure GetCityMuenchenLbl(): Text[30]
    begin
        exit(CityMuenchenLbl);
    end;

    procedure GetCityMuensterLbl(): Text[30]
    begin
        exit(CityMuensterLbl);
    end;

    procedure GetCityMusterstadtLbl(): Text[30]
    begin
        exit(CityMusterstadtLbl);
    end;

    procedure GetCityMontemurloPoLbl(): Text[30]
    begin
        exit(CityMontemurloPoLbl);
    end;

    procedure GetCityNeuDelhiLbl(): Text[30]
    begin
        exit(CityNeuDelhiLbl);
    end;

    procedure GetCityNeuWulmstorfLbl(): Text[30]
    begin
        exit(CityNeuWulmstorfLbl);
    end;

    procedure GetCityNrnbergLbl(): Text[30]
    begin
        exit(CityNrnbergLbl);
    end;

    procedure GetCityOeldeLbl(): Text[30]
    begin
        exit(CityOeldeLbl);
    end;

    procedure GetCityOffenburgLbl(): Text[30]
    begin
        exit(CityOffenburgLbl);
    end;

    procedure GetCityPaderbornLbl(): Text[30]
    begin
        exit(CityPaderbornLbl);
    end;

    procedure GetCityPilsenLbl(): Text[30]
    begin
        exit(CityPilsenLbl);
    end;

    procedure GetCityRahdenLbl(): Text[30]
    begin
        exit(CityRahdenLbl);
    end;

    procedure GetCityRoemhildLbl(): Text[30]
    begin
        exit(CityRoemhildLbl);
    end;

    procedure GetCityRosenheimLbl(): Text[30]
    begin
        exit(CityRosenheimLbl);
    end;

    procedure GetCitySaarbrckenLbl(): Text[30]
    begin
        exit(CitySaarbrckenLbl);
    end;

    procedure GetCitySalzburgLbl(): Text[30]
    begin
        exit(CitySalzburgLbl);
    end;

    procedure GetCitySchenefeldHolsteinLbl(): Text[30]
    begin
        exit(CitySchenefeldHolsteinLbl);
    end;

    procedure GetCitySchweinfurtLbl(): Text[30]
    begin
        exit(CitySchweinfurtLbl);
    end;

    procedure GetCitySiegburgLbl(): Text[30]
    begin
        exit(CitySiegburgLbl);
    end;

    procedure GetCitySindelfingenLbl(): Text[30]
    begin
        exit(CitySindelfingenLbl);
    end;

    procedure GetCitySeoulLbl(): Text[30]
    begin
        exit(CitySeoulLbl);
    end;

    procedure GetCityShenZhenLbl(): Text[30]
    begin
        exit(CityShenZhenLbl);
    end;

    procedure GetCitySialkotLbl(): Text[30]
    begin
        exit(CitySialkotLbl);
    end;

    procedure GetCityStMoritzLbl(): Text[30]
    begin
        exit(CityStMoritzLbl);
    end;

    procedure GetCityTahlheimLbl(): Text[30]
    begin
        exit(CityTahlheimLbl);
    end;

    procedure GetCityThessalonikiLbl(): Text[30]
    begin
        exit(CityThessalonikiLbl);
    end;

    procedure GetCityTraunLbl(): Text[30]
    begin
        exit(CityTraunLbl);
    end;

    procedure GetCityTrierLbl(): Text[30]
    begin
        exit(CityTrierLbl);
    end;

    procedure GetCityTuttlingenLbl(): Text[30]
    begin
        exit(CityTuttlingenLbl);
    end;

    procedure GetCityUntergriesbachLbl(): Text[30]
    begin
        exit(CityUntergriesbachLbl);
    end;

    procedure GetCityWiesbadenLbl(): Text[30]
    begin
        exit(CityWiesbadenLbl);
    end;

    procedure GetCityWissenLbl(): Text[30]
    begin
        exit(CityWissenLbl);
    end;

    procedure GetCityWolfenbuettelLbl(): Text[30]
    begin
        exit(CityWolfenbuettelLbl);
    end;

    procedure GetCityWommelsLbl(): Text[30]
    begin
        exit(CityWommelsLbl);
    end;

    procedure GetCityWrzburgLbl(): Text[30]
    begin
        exit(CityWrzburgLbl);
    end;

    procedure GetCityZhejiangLbl(): Text[30]
    begin
        exit(CityZhejiangLbl);
    end;

    procedure GetCityZhuhaiLbl(): Text[30]
    begin
        exit(CityZhuhaiLbl);
    end;

    procedure GetCityZuerichLbl(): Text[30]
    begin
        exit(CityZuerichLbl);
    end;

    procedure GetCityZwickauLbl(): Text[30]
    begin
        exit(CityZwickauLbl);
    end;

    procedure GetMarktTok(): Text[100]
    begin
        exit(MarktTok);
    end;

    procedure GetAddress2SamsungDongKangLbl(): Text[50]
    begin
        exit(Address2SamsungDongKangLbl);
    end;

    procedure GetNeumarktTok(): Text[100]
    begin
        exit(NeumarktTok);
    end;

    procedure GetPrinzipalmarktTok(): Text[100]
    begin
        exit(PrinzipalmarktTok);
    end;
}




