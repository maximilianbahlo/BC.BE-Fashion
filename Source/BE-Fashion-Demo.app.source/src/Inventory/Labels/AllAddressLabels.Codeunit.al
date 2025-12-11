namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240968 "All Address Labels"
{
    Access = Internal;

    var

        // === Cities ===
        BerlinLbl: Label 'Berlin';
        ChennaiLbl: Label 'Chennai';
        ChittagongLbl: Label 'Chittagong';
        CityBerlinLbl: Label 'Berlin';
        CityChennaiLbl: Label 'Chennai';
        CityDresdenLbl: Label 'Dresden';
        CityFrankfurtLbl: Label 'Frankfurt';
        CityHalleLbl: Label 'Halle';
        CityHamburgLbl: Label 'Hamburg';
        CityIstanbulLbl: Label 'Istanbul';
        CityLeipzigLbl: Label 'Leipzig';
        CityShanghaiLbl: Label 'Shanghai';
        CityStuttgartLbl: Label 'Stuttgart';
        DarmstadtLbl: Label 'Darmstadt';
        DresdenLbl: Label 'Dresden';
        DubaiLbl: Label 'Dubai';
        HamburgLbl: Label 'Hamburg';
        HeidelbergLbl: Label 'Heidelberg';
        HongKongLbl: Label 'HongKong';
        IstanbulLbl: Label 'Istanbul';
        KolnLbl: Label 'Koln';
        LeipzigLbl: Label 'Leipzig';
        MunichLbl: Label 'Munich';  //City München
        MunsterLbl: Label 'Munster';
        NingboLbl: Label 'Ningbo';
        OldenburgLbl: Label 'Oldenburg';
        RotterdamLbl: Label 'Rotterdam';
        ShanghaiLbl: Label 'Shanghai';
        StuttgartLbl: Label 'Stuttgart';
        ViennaLbl: Label 'Vienna';
        // === Post Codes ===
        PostCode00000Tok: Label '00000', Locked = true;
        PostCode01067Tok: Label '01067', Locked = true;
        PostCode03131Tok: Label '03131', Locked = true;
        PostCode04109Tok: Label '04109', Locked = true;
        PostCode04158SpaceTok: Label '04158 ', Locked = true;
        PostCode04159Tok: Label '04159', Locked = true;
        PostCode04179Tok: Label '04179', Locked = true;
        PostCode04228Tok: Label '04228', Locked = true;
        PostCode04229Tok: Label '04229', Locked = true;
        PostCode04275SpaceTok: Label '04275 ', Locked = true;
        PostCode04275Tok: Label '04275', Locked = true;
        PostCode04277SpaceTok: Label '04277 ', Locked = true;
        PostCode04288Tok: Label '04288', Locked = true;
        PostCode04318SpaceTok: Label '04318 ', Locked = true;
        PostCode04347SpaceTok: Label '04347 ', Locked = true;
        PostCode06108Tok: Label '06108', Locked = true;
        PostCode09111Tok: Label '09111', Locked = true;
        PostCode09113SpaceTok: Label '09113 ', Locked = true;
        PostCode09114SpaceTok: Label '09114 ', Locked = true;
        PostCode09116SpaceTok: Label '09116 ', Locked = true;
        PostCode09123SpaceTok: Label '09123 ', Locked = true;
        PostCode09235SpaceTok: Label '09235 ', Locked = true;
        PostCode09247SpaceTok: Label '09247 ', Locked = true;
        PostCode10178Tok: Label '10178', Locked = true;
        PostCode10243Tok: Label '10243', Locked = true;
        PostCode10405Tok: Label '10405', Locked = true;
        PostCode10435Tok: Label '10435', Locked = true;
        PostCode10629Tok: Label '10629', Locked = true;
        PostCode10719Tok: Label '10719', Locked = true;
        PostCode10785Tok: Label '10785', Locked = true;
        PostCode10969Tok: Label '10969', Locked = true;
        PostCode110019Tok: Label '110019', Locked = true;
        PostCode110020Tok: Label '110020', Locked = true;
        PostCode110092Tok: Label '110092', Locked = true;
        PostCode1100Tok: Label '1100', Locked = true;
        PostCode12043Tok: Label '12043', Locked = true;
        PostCode1230Tok: Label '1230', Locked = true;
        PostCode1330Tok: Label '1330', Locked = true;
        PostCode20095Tok: Label '20095', Locked = true;
        PostCode20144Tok: Label '20144', Locked = true;
        PostCode20251Tok: Label '20251', Locked = true;
        PostCode20354Tok: Label '20354', Locked = true;
        PostCode20457Tok: Label '20457', Locked = true;
        PostCode31011Tok: Label '31011', Locked = true;
        PostCode314400Tok: Label '314400', Locked = true;
        PostCode34540Tok: Label '34540', Locked = true;
        PostCode39100Tok: Label '39100', Locked = true;
        PostCode45128Tok: Label '45128', Locked = true;
        PostCode45130Tok: Label '45130', Locked = true;
        PostCode45219Tok: Label '45219', Locked = true;
        PostCode45307Tok: Label '45307', Locked = true;
        PostCode45476Tok: Label '45476', Locked = true;
        PostCode48143Tok: Label '48143', Locked = true;
        PostCode50667Tok: Label '50667', Locked = true;
        PostCode50672Tok: Label '50672', Locked = true;
        PostCode50823Tok: Label '50823', Locked = true;
        PostCode50931Tok: Label '50931', Locked = true;
        PostCode51105Tok: Label '51105', Locked = true;
        PostCode51310Tok: Label '51310', Locked = true;
        PostCode59013Tok: Label '59013', Locked = true;
        PostCode600001Tok: Label '600001', Locked = true;
        PostCode6331Tok: Label '6331', Locked = true;
        PostCode71063Tok: Label '71063', Locked = true;
        PostCode71065Tok: Label '71065', Locked = true;
        PostCode7600Tok: Label '7600', Locked = true;
        PostCode785641Tok: Label '785641', Locked = true;
        PostCode80336Tok: Label '80336', Locked = true;
        PostCode80539Tok: Label '80539', Locked = true;
        PostCode80798Tok: Label '80798', Locked = true;
        PostCode80802Tok: Label '80802', Locked = true;
        PostCode80997Tok: Label '80997', Locked = true;
        PostCode81243Tok: Label '81243', Locked = true;
        PostCode81667Tok: Label '81667', Locked = true;
        PostCode99084SpaceTok: Label '99084 ', Locked = true;
        PostCode99085SpaceTok: Label '99085 ', Locked = true;
        PostCode99089SpaceTok: Label '99089 ', Locked = true;
        PostCode99094SpaceTok: Label '99094 ', Locked = true;
        PostCode99096SpaceTok: Label '99096 ', Locked = true;
        PostCodeA4101Tok: Label 'A-4101', Locked = true;
        PostCodeA8020Tok: Label 'A-8020', Locked = true;
        PostCodeAT6330Tok: Label 'AT-6330', Locked = true;
        PostCodeBE2880Tok: Label 'BE-2880', Locked = true;
        PostCodeCH6877Tok: Label 'CH-6877', Locked = true;
        PostCodeCH75Tok: Label 'CH-75', Locked = true;
        PostCodeChemnitzerstr456Tok: Label 'Chemnitzerstr. 456', Locked = true;
        PostCodecsiu250Tok: Label 'csi u. 250.', Locked = true;
        PostCodeDE20097Tok: Label 'DE-20097', Locked = true;
        PostCodeDK2100Tok: Label 'DK-2100', Locked = true;
        PostCodeFischerring5Tok: Label 'Fischerring 5', Locked = true;
        PostCodeMarktplatz27Tok: Label 'Marktplatz 27', Locked = true;
        PostCodeNum01069Tok: Label '01069', Locked = true;
        PostCodeNum012345Tok: Label '012345', Locked = true;
        PostCodeNum04109Tok: Label '04109', Locked = true;
        PostCodeNum04228Tok: Label '04228', Locked = true;
        PostCodeNum04229Tok: Label '04229', Locked = true;
        PostCodeNum04288Tok: Label '04288', Locked = true;
        PostCodeNum04289Tok: Label '04289', Locked = true;
        PostCodeNum04299Tok: Label '04299', Locked = true;
        PostCodeNum04315Tok: Label '04315', Locked = true;
        PostCodeNum06108Tok: Label '06108', Locked = true;
        PostCodeNum06254Tok: Label '06254', Locked = true;
        PostCodeNum06844Tok: Label '06844', Locked = true;
        PostCodeNum09111Tok: Label '09111', Locked = true;
        PostCodeNum10115Tok: Label '10115', Locked = true;
        PostCodeNum10117Tok: Label '10117', Locked = true;
        PostCodeNum10627Tok: Label '10627', Locked = true;
        PostCodeNum10789Tok: Label '10789', Locked = true;
        PostCodeNum10967Tok: Label '10967', Locked = true;
        PostCodeNum12163Tok: Label '12163', Locked = true;
        PostCodeNum12345Tok: Label '12345', Locked = true;
        PostCodeNum12351Tok: Label '12351', Locked = true;
        PostCodeNum12679Tok: Label '12679', Locked = true;
        PostCodeNum13364Tok: Label '13364', Locked = true;
        PostCodeNum13581Tok: Label '13581', Locked = true;
        PostCodeNum14480Tok: Label '14480', Locked = true;
        PostCodeNum15363Tok: Label '15363', Locked = true;
        PostCodeNum15745Tok: Label '15745', Locked = true;
        PostCodeNum18055Tok: Label '18055', Locked = true;
        PostCodeNum18439Tok: Label '18439', Locked = true;
        PostCodeNum20095Tok: Label '20095', Locked = true;
        PostCodeNum20457Tok: Label '20457', Locked = true;
        PostCodeNum2100Tok: Label '2100', Locked = true;
        PostCodeNum21029Tok: Label '21029', Locked = true;
        PostCodeNum21073Tok: Label '21073', Locked = true;
        PostCodeNum21335Tok: Label '21335', Locked = true;
        PostCodeNum21465Tok: Label '21465', Locked = true;
        PostCodeNum22041Tok: Label '22041', Locked = true;
        PostCodeNum22391Tok: Label '22391', Locked = true;
        PostCodeNum22609Tok: Label '22609', Locked = true;
        PostCodeNum22850Tok: Label '22850', Locked = true;
        PostCodeNum23552Tok: Label '23552', Locked = true;
        PostCodeNum24103Tok: Label '24103', Locked = true;
        PostCodeNum24937Tok: Label '24937', Locked = true;
        PostCodeNum2723RTTok: Label '2723 RT', Locked = true;
        PostCodeNum28195Tok: Label '28195', Locked = true;
        PostCodeNum292929Tok: Label '29292 9', Locked = true;
        PostCodeNum29292Tok: Label '29292', Locked = true;
        PostCodeNum30159Tok: Label '30159', Locked = true;
        PostCodeNum33098Tok: Label '33098', Locked = true;
        PostCodeNum33602Tok: Label '33602', Locked = true;
        PostCodeNum34117Tok: Label '34117', Locked = true;
        PostCodeNum35390Tok: Label '35390', Locked = true;
        PostCodeNum37073Tok: Label '37073', Locked = true;
        PostCodeNum38100Tok: Label '38100', Locked = true;
        PostCodeNum39104Tok: Label '39104', Locked = true;
        PostCodeNum4020Tok: Label '4020', Locked = true;
        PostCodeNum40211Tok: Label '40211', Locked = true;
        PostCodeNum40212Tok: Label '40212', Locked = true;
        PostCodeNum40244Tok: Label '40244', Locked = true;
        PostCodeNum40721Tok: Label '40721', Locked = true;
        PostCodeNum40764Tok: Label '40764', Locked = true;
        PostCodeNum41061Tok: Label '41061', Locked = true;
        PostCodeNum41460Tok: Label '41460', Locked = true;
        PostCodeNum42103Tok: Label '42103', Locked = true;
        PostCodeNum42651Tok: Label '42651', Locked = true;
        PostCodeNum43383Tok: Label '43383', Locked = true;
        PostCodeNum44137Tok: Label '44137', Locked = true;
        PostCodeNum44532Tok: Label '44532', Locked = true;
        PostCodeNum45127Tok: Label '45127', Locked = true;
        PostCodeNum45133Tok: Label '45133', Locked = true;
        PostCodeNum45472Tok: Label '45472', Locked = true;
        PostCodeNum45657Tok: Label '45657', Locked = true;
        PostCodeNum46047Tok: Label '46047', Locked = true;
        PostCodeNum46395Tok: Label '46395', Locked = true;
        PostCodeNum48143Tok: Label '48143', Locked = true;
        PostCodeNum49074Tok: Label '49074', Locked = true;
        PostCodeNum49293Tok: Label '49293', Locked = true;
        PostCodeNum5020Tok: Label '5020', Locked = true;
        PostCodeNum50354Tok: Label '50354', Locked = true;
        PostCodeNum50667Tok: Label '50667', Locked = true;
        PostCodeNum51373Tok: Label '51373', Locked = true;
        PostCodeNum51465Tok: Label '51465', Locked = true;
        PostCodeNum52249Tok: Label '52249', Locked = true;
        PostCodeNum52349Tok: Label '52349', Locked = true;
        PostCodeNum53840Tok: Label '53840', Locked = true;
        PostCodeNum54290Tok: Label '54290', Locked = true;
        PostCodeNum5441Tok: Label '5441', Locked = true;
        PostCodeNum55116Tok: Label '55116', Locked = true;
        PostCodeNum56068Tok: Label '56068', Locked = true;
        PostCodeNum57072Tok: Label '57072', Locked = true;
        PostCodeNum58585Tok: Label '58585', Locked = true;
        PostCodeNum59065Tok: Label '59065', Locked = true;
        PostCodeNum59423Tok: Label '59423', Locked = true;
        PostCodeNum6020Tok: Label '6020', Locked = true;
        PostCodeNum60311Tok: Label '60311', Locked = true;
        PostCodeNum60313Tok: Label '60313', Locked = true;
        PostCodeNum60327Tok: Label '60327', Locked = true;
        PostCodeNum60388Tok: Label '60388', Locked = true;
        PostCodeNum60439Tok: Label '60439', Locked = true;
        PostCodeNum61348Tok: Label '61348', Locked = true;
        PostCodeNum63205Tok: Label '63205', Locked = true;
        PostCodeNum63263Tok: Label '63263', Locked = true;
        PostCodeNum63450Tok: Label '63450', Locked = true;
        PostCodeNum63739Tok: Label '63739', Locked = true;
        PostCodeNum64331Tok: Label '64331', Locked = true;
        PostCodeNum65183Tok: Label '65183', Locked = true;
        PostCodeNum65185Tok: Label '65185', Locked = true;
        PostCodeNum65843Tok: Label '65843', Locked = true;
        PostCodeNum66111Tok: Label '66111', Locked = true;
        PostCodeNum66424Tok: Label '66424', Locked = true;
        PostCodeNum66538Tok: Label '66538', Locked = true;
        PostCodeNum66740Tok: Label '66740', Locked = true;
        PostCodeNum67061Tok: Label '67061', Locked = true;
        PostCodeNum67655Tok: Label '67655', Locked = true;
        PostCodeNum68161Tok: Label '68161', Locked = true;
        PostCodeNum68519Tok: Label '68519', Locked = true;
        PostCodeNum70173Tok: Label '70173', Locked = true;
        PostCodeNum76133Tok: Label '76133', Locked = true;
        PostCodeNum77652Tok: Label '77652', Locked = true;
        PostCodeNum80331Tok: Label '80331', Locked = true;
        PostCodeNum80997Tok: Label '80997', Locked = true;
        PostCodeNum81243Tok: Label '81243', Locked = true;
        PostCodeNum83022Tok: Label '83022', Locked = true;
        PostCodeNum86150Tok: Label '86150', Locked = true;
        PostCodeNum89073Tok: Label '89073', Locked = true;
        PostCodeNum8984Tok: Label '8984', Locked = true;
        PostCodeNum90402Tok: Label '90402', Locked = true;
        PostCodeNum91052Tok: Label '91052', Locked = true;
        PostCodeNum94242Tok: Label '94242', Locked = true;
        PostCodeNum97070Tok: Label '97070', Locked = true;
        PostCodeNum98765Tok: Label '98765', Locked = true;
        PostCodeNum9900Tok: Label '9900', Locked = true;

        // === Streets ===
        Address1467ARoadNo13Tok: Label '1467/A, Road No. 13';
        AddressAeussereZwickauerStr41Lbl: Label 'Aeussere-Zwickauer-Str. 41';
        AddressAlexanderplatz15Tok: Label 'Alexanderplatz 15';
        AddressAlterDorfweg44Lbl: Label 'Alter Dorfweg 44';
        AddressAugsburgallee8Lbl: Label 'Augsburgallee 8';
        AddressAugustBebelStrae201Lbl: Label 'August-Bebel-Straße 201';
        AddressAugustBebelStrasseTok: Label 'August-Bebel-Straße';
        AddressBachstrae123Lbl: Label 'Bachstraße 123';
        AddressBachstrasse21Tok: Label 'Bachstraße 21';
        AddressBadenWrttembergstrasse101Lbl: Label 'Baden-Württembergstrasse 101';
        AddressBahnhofstrasse971Lbl: Label 'Bahnhofstrasse 971';
        AddressBaishiqiaoRoadTok: Label 'Baishiqiao Road';
        AddressBeethovenallee95Lbl: Label 'Beethovenallee 95';
        AddressBeethovenstrae22Lbl: Label 'Beethovenstraße 22';
        AddressBeethovenstrasse11Tok: Label 'Beethovenstrasse 11';
        AddressBeethovenstrasse22Tok: Label 'Beethovenstraße 22';
        AddressBeethovenweg16Tok: Label 'Beethovenweg 16';
        AddressBeethovenweg28Tok: Label 'Beethovenweg 28';
        AddressBergstrae42Lbl: Label 'Bergstraße 42';
        AddressBergstrae78Lbl: Label 'Bergstraße 78';
        AddressBerlinerAllee5aLbl: Label 'Berliner Allee 5a';
        AddressBerlinerplatz333Lbl: Label 'Berlinerplatz 333';
        AddressBismarckallee67Lbl: Label 'Bismarckallee 67';
        AddressBismarckplatz3Tok: Label 'Bismarckplatz 3';
        AddressBismarckstrae17Lbl: Label 'Bismarckstraße 17';
        AddressBismarckstrae4cLbl: Label 'Bismarckstraße 4c';
        AddressBonnerplatz4Lbl: Label 'Bonnerplatz 4';
        AddressBonnerstrasse46Lbl: Label 'Bonnerstrasse 46';
        AddressBornaerStrae20Lbl: Label 'Bornaer Straße 20';
        AddressBrandenburgerstrasse12Lbl: Label 'Brandenburgerstrasse 12';
        AddressBrckenstrae6Lbl: Label 'Brückenstraße 6';
        AddressBrechtgasse555Lbl: Label 'Brechtgasse 555';
        AddressBremerplatz44Lbl: Label 'Bremerplatz 44';
        AddressBrgerplatz122Lbl: Label 'Bürgerplatz 122';
        AddressBrgerstrae85Lbl: Label 'Bürgerstraße 85';
        AddressBuchungsweg2Tok: Label 'Buchungsweg 2';
        AddressBuergerplatz12Tok: Label 'Bürgerplatz 12';
        AddressBuergerplatz17Tok: Label 'Bürgerplatz 17';
        AddressBuergerstrasse8Tok: Label 'Bürgerstraße 8';
        AddressBuergerweg18Tok: Label 'Bürgerweg 18';
        AddressChemnitzerplatz27Lbl: Label 'Chemnitzerplatz 27';
        AddressChemnitzerstr456Lbl: Label 'Chemnitzerstr. 456';
        AddressChemnitzerstrasse7Lbl: Label 'Chemnitzerstrasse 7';
        AddressConstructionBuildingTok: Label 'Construction Building';
        AddressDarHouseJinnahStreetTok: Label 'Dar House, Jinnah Street';
        AddressDorfstrae38Lbl: Label 'Dorfstraße 38';
        AddressDortmundplatz15Lbl: Label 'Dortmundplatz 15';
        AddressDresdenerstrasse90Lbl: Label 'Dresdenerstrasse 90';
        AddressEdelsteinweg22Lbl: Label 'Edelsteinweg 22';
        AddressEgerlandstr1Lbl: Label 'Egerlandstr. 1';
        AddressEinsteinstrae30Lbl: Label 'Einsteinstraße 30';
        AddressEinsteinweg4Lbl: Label 'Einsteinweg 4';
        AddressEleganzstrae15Lbl: Label 'Eleganzstraße 15';
        AddressElisabethinergasse22Tok: Label 'Elisabethinergasse 22';
        AddressEmslandallee77Lbl: Label 'Emslandallee 77';
        AddressErfurtallee1Lbl: Label 'Erfurtallee 1';
        AddressFeldweg2Lbl: Label 'Feldweg 2';
        AddressFinkenweg321Lbl: Label 'Finkenweg 321';
        AddressFrankfurterplatz4Lbl: Label 'Frankfurterplatz 4';
        AddressFriedenstrae33Lbl: Label 'Friedenstraße 33';
        AddressFriedrichstrasse28Tok: Label 'Friedrichstraße 28';
        AddressFriedrichstrasse555Lbl: Label 'Friedrichstrasse 555';
        AddressFriedrichstrasse789Lbl: Label 'Friedrichstrasse 789';
        AddressFuldastrasse11Lbl: Label 'Fuldastrasse 11';
        AddressFuldastrasse49Lbl: Label 'Fuldastrasse 49';
        AddressGartenstrae3Lbl: Label 'Gartenstraße 3';
        AddressGartenweg11Lbl: Label 'Gartenweg 11';
        AddressGeorgSchumannStrae101Lbl: Label 'Georg-Schumann-Straße 101';
        AddressGeorgSchumannStrasse150Tok: Label 'Georg-Schumann-Straße 150';
        AddressGeorgSchwarzStrae789Lbl: Label 'Georg-Schwarz-Straße 789';
        AddressGeorgSchwarzStrasse140Tok: Label 'Georg-Schwarz-Straße 140';
        AddressGoebbelsplatz246Lbl: Label 'Goebbelsplatz 246';
        AddressGoetheallee33Tok: Label 'Goetheallee 33';
        AddressGoetheplatz157Lbl: Label 'Goetheplatz 157';
        AddressGoetheplatz15Tok: Label 'Goetheplatz 15';
        AddressGoetheplatz30Lbl: Label 'Goetheplatz 30';
        AddressGoetheplatz3Tok: Label 'Goetheplatz 3';
        AddressGoethestrasse19Tok: Label 'Goethestraße 19';
        AddressGoethestrasse25Tok: Label 'Goethestraße 25';
        AddressGoethestrasse66Lbl: Label 'Goethestrasse 66';
        AddressGrneStraе99Lbl: Label 'Grüne Straße 99';
        AddressGttingenallee909Lbl: Label 'Göttingenallee 909';
        AddressGutenbergplatz22Lbl: Label 'Gutenbergplatz 22';
        AddressGutenbergplatz6Tok: Label 'Gutenbergplatz 6';
        AddressGutenbergstrasse567Lbl: Label 'Gutenbergstrasse 567';
        AddressGutenbergstrasse5Tok: Label 'Gutenbergstraße 5';
        AddressGutenbergweg6Tok: Label 'Gutenbergweg 6';
        AddressGutenbergweg9Tok: Label 'Gutenbergweg 9';
        AddressHanauweg16Lbl: Label 'Hanauweg 16';
        AddressHansBredowStr8Lbl: Label 'Hans-Bredow-Str. 8';
        AddressHansestrasse789Lbl: Label 'Hansestrasse 789';
        AddressHauptstr17aLbl: Label 'Hauptstr. 17 a';
        AddressHauptstrae1Lbl: Label 'Hauptstraße 1';
        AddressHauptstrae5Lbl: Label 'Hauptstraße 5';
        AddressHauptstrasse15Tok: Label 'Hauptstraße 15';
        AddressHauptstrasseTok: Label 'Hauptstraße';
        AddressHavelallee128Lbl: Label 'Havelallee 128';
        AddressHeidelbergweg321Lbl: Label 'Heidelbergweg 321';
        AddressHeilbronnerstrasse11Lbl: Label 'Heilbronnerstrasse 11';
        AddressHerrmannplatz1Lbl: Label 'Herrmannplatz 1';
        AddressHerrmanplatz7Lbl: Label 'Herrmanplatz 7';
        AddressHessenweg6Lbl: Label 'Hessenweg 6';
        AddressHintergasse12Lbl: Label 'Hintergasse 12';
        AddressHohenstaufenstrasse27Tok: Label 'Hohenstaufenstraße 27';
        AddressHolstenstr63Lbl: Label 'Holstenstr. 63';
        AddressHouse36Road18Sector7Tok: Label 'House-36, Road-18, Sector-7';
        AddressHumboldtplatz456Lbl: Label 'Humboldtplatz 456';
        AddressHumboldtstrae63Lbl: Label 'Humboldtstraße 63';
        AddressHumboldtstrasse11Tok: Label 'Humboldtstraße 11';
        AddressHumboldtstrasse123Lbl: Label 'Humboldtstrasse 123';
        AddressHumboldtstrasse14Tok: Label 'Humboldtstraße 14';
        AddressHumboldtstrasse32Tok: Label 'Humboldtstraße 32';
        AddressJenaerplatz20Lbl: Label 'Jenaerplatz 20';
        AddressJenaerplatz31Lbl: Label 'Jenaerplatz 31';
        AddressJlichplatz43Lbl: Label 'Jülichplatz 43';
        AddressJuedenstr6Lbl: Label 'Juedenstr. 6';
        AddressKarlLiebknechtStrae456Lbl: Label 'Karl-Liebknecht-Straße 456';
        AddressKarlLiebknechtStrasse141Tok: Label 'Karl-Liebknecht-Straße 141';
        AddressKarlMarxAllee789Lbl: Label 'Karl-Marx-Allee 789';
        AddressKarlMarxStrasse25Tok: Label 'Karl-Marx-Straße 25';
        AddressKarlsruherweg77Lbl: Label 'Karlsruherweg 77';
        AddressKarmarschstr5Lbl: Label 'Karmarschstr. 5';
        AddressKasselstrasse27Lbl: Label 'Kasselstrasse 27';
        AddressKielstrasse3Lbl: Label 'Kielstrasse 3';
        AddressKirchenstr2Lbl: Label 'Kirchenstr. 2';
        AddressKirchstrae456Lbl: Label 'Kirchstraße  456';
        AddressKirchstrae80Lbl: Label 'Kirchstraße 80';
        AddressKnigsallee9Lbl: Label 'Königsallee 9';
        AddressKnigsplatz789Lbl: Label 'Königsplatz 789';
        AddressKnigstrae22Lbl: Label 'Königstraße 22';
        AddressKoblenzerweg71Lbl: Label 'Koblenzerweg 71';
        AddressKrpelinerStr7Lbl: Label 'Kröpeliner Str. 7';
        AddressKruindersweg94Lbl: Label 'Kruindersweg 94';
        AddressKurtEisnerStrae301Lbl: Label 'Kurt-Eisner-Straße 301';
        AddressKurtEisnerStrasseTok: Label 'Kurt-Eisner-Straße';
        AddressLadestr210Tok: Label 'Ladestr. 2-10';
        AddressLahnplatz202Lbl: Label 'Lahnplatz 202';
        AddressLessingstrae14Lbl: Label 'Lessingstraße 14';
        AddressLindenallee456Lbl: Label 'Lindenallee 456';
        AddressLindenstrae1Lbl: Label 'Lindenstraße 1';
        AddressLneburgerweg15Lbl: Label 'Lüneburgerweg 15';
        AddressLudgeristr56Lbl: Label 'Ludgeristr. 56';
        AddressLudwigsburgerstrasse2Lbl: Label 'Ludwigsburgerstrasse 2';
        AddressLutherallee12Tok: Label 'Lutherallee 12';
        AddressLutherplatz141Lbl: Label 'Lutherplatz 141';
        AddressLutherplatz14Tok: Label 'Lutherplatz 14';
        AddressLutherplatz9Tok: Label 'Lutherplatz 9';
        AddressMagdeburgerplatz116Lbl: Label 'Magdeburgerplatz 116';
        AddressMagdeburgerstrasse78Lbl: Label 'Magdeburgerstrasse 78';
        AddressMainzerstrasse789Lbl: Label 'Mainzerstrasse 789';
        AddressMannheimerstrasse56Lbl: Label 'Mannheimerstrasse 56';
        AddressMannheimerweg147Lbl: Label 'Mannheimerweg 147';
        AddressMarienstr14Lbl: Label 'Marienstr. 14';
        AddressMarktplatz14Tok: Label 'Marktplatz 14';
        AddressMarktstrae6aLbl: Label 'Marktstraße 6a';
        AddressMecklenburgerplatz22Lbl: Label 'Mecklenburgerplatz 22';
        AddressMhlenweg1501Lbl: Label 'Mühlenweg 1501';
        AddressMnchnerstrasse404Lbl: Label 'Münchnerstrasse 404';
        AddressMnckebergStr123Lbl: Label 'Mönckeberg Str. 123';
        AddressMnckebergStreet1Lbl: Label 'Mönckeberg Street 1';
        AddressModehausstrasse101Lbl: Label 'Modehausstrasse 101';
        AddressModestrae12Lbl: Label 'Modestraße 12';
        AddressMozartplatz123Lbl: Label 'Mozartplatz 123';
        AddressMozartstrasse8Tok: Label 'Mozartstraße 8';
        AddressMozartweg14Tok: Label 'Mozartweg 14';
        AddressMozartweg20Tok: Label 'Mozartweg 20';
        AddressMozartweg24Lbl: Label 'Mozartweg 24';
        AddressMozartweg56Lbl: Label 'Mozartweg 56';
        AddressMozartweg5Lbl: Label 'Mozartweg 5';
        AddressMusterstrae1Lbl: Label 'Musterstraße 1';
        AddressNeukllnerstrasse64Lbl: Label 'Neuköllnerstrasse 64';
        AddressNeustrelitzplatz47Lbl: Label 'Neustrelitzplatz 47';
        AddressNingboRoad231cTok: Label 'Ningbo Road 231c';
        AddressNonnenstrae34Lbl: Label 'Nonnenstraße 34';
        AddressNrnbergerplatz341Lbl: Label 'Nürnbergerplatz 341';
        AddressNum10GGlamourStrNFashionLbl: Label '10,G. Glamour Str., N. Fashion';
        AddressOberhausenplatz74Lbl: Label 'Oberhausenplatz 74';
        AddressObernstrLbl: Label 'Obernstr.';
        AddressOberstdorfallee3Lbl: Label 'Oberstdorfallee 3';
        AddressOdenwaldweg19Lbl: Label 'Odenwaldweg 19';
        AddressOldenburgerweg23Lbl: Label 'Oldenburgerweg 23';
        AddressOssenreyerstr5Lbl: Label 'Ossenreyerstr. 5';
        AddressPaderbornerweg303Lbl: Label 'Paderbornerweg 303';
        AddressPaulstrae123Lbl: Label 'Paulstraße 123,';
        AddressPlazaAve1101Lbl: Label 'Plaza Ave 1101';
        AddressPoststrae123Lbl: Label 'Poststraße 123';
        AddressPotsdamerstrasse1Lbl: Label 'Potsdamerstrasse 1';
        AddressPrenzlauerAllee9Tok: Label 'Prenzlauer Allee 9';
        AddressRathausallee555Lbl: Label 'Rathausallee 555';
        AddressReichenbachstrasse789Lbl: Label 'Reichenbachstrasse 789';
        AddressRgenstrasse99Lbl: Label 'Rügenstrasse 99';
        AddressRheinlandweg46Lbl: Label 'Rheinlandweg 46';
        AddressRhinelandplatz124Lbl: Label 'Rhinelandplatz 124';
        AddressRhinestrasse101Lbl: Label 'Rhinestrasse 101';
        AddressRingstrae54Lbl: Label 'Ringstraße 54';
        AddressRmerstrasse123Lbl: Label 'Römerstrasse 123';
        AddressRobertKochStrae678Lbl: Label 'Robert-Koch-Straße 678';
        AddressRosenheimerstrasse147Lbl: Label 'Rosenheimerstrasse 147';
        AddressRosenstr25Lbl: Label 'Rosenstr. 25';
        AddressRosenstrae54Lbl: Label 'Rosenstraße 54';
        AddressRostockerplatz58Lbl: Label 'Rostockerplatz 58';
        AddressSaalestrasse4Lbl: Label 'Saalestrasse 4';
        AddressSaarbrckenweg123Lbl: Label 'Saarbrückenweg 123';
        AddressSalzburgerPlatz21CLbl: Label 'Salzburger Platz 21C';
        AddressSamtweg7Lbl: Label 'Samtweg 7';
        AddressSchillerplatz7Tok: Label 'Schillerplatz 7';
        AddressSchillerplatz84Lbl: Label 'Schillerplatz 84';
        AddressSchillerstrae7Lbl: Label 'Schillerstraße 7';
        AddressSchillerweg14Tok: Label 'Schillerweg 14';
        AddressSchillerweg81Lbl: Label 'Schillerweg 81';
        AddressSchillerweg8Tok: Label 'Schillerweg 8';
        AddressSchlossallee987Lbl: Label 'Schlossallee 987';
        AddressSchlossplatz14Tok: Label 'Schlossplatz 14';
        AddressSchlossplatz22Tok: Label 'Schlossplatz 22';
        AddressSchlossplatz789Lbl: Label 'Schlossplatz 789';
        AddressSchlossplatz9Tok: Label 'Schlossplatz 9,';
        AddressSchlossstr14Lbl: Label 'Schlossstr. 14';
        AddressSchlossstrae37Lbl: Label 'Schlossstraße 37';
        AddressSchlossstrasse30Tok: Label 'Schlossstraße 30';
        AddressSchoenhauserAllee18Tok: Label 'Schönhauser Allee 18';
        AddressSchuhgasse3Lbl: Label 'Schuhgasse 3';
        AddressSchuhstr77Lbl: Label 'Schuhstr. 77';
        AddressSchumannstrae6Lbl: Label 'Schumannstraße 6';
        AddressSchwarzwaldallee763Lbl: Label 'Schwarzwaldallee 763';
        AddressSchwarzwaldweg789Lbl: Label 'Schwarzwaldweg 789';
        AddressSchwerinerweg50Lbl: Label 'Schwerinerweg 50';
        AddressSirupminenstrasse3Tok: Label 'Sirupminenstraße 34';
        AddressSpandauerStrasse7Tok: Label 'Spandauer Straße 7';
        AddressSpeyerplatz4bLbl: Label 'Speyerplatz 4b';
        AddressSportplatz10Lbl: Label 'Sportplatz 10';
        AddressSteinstr11Lbl: Label 'Steinstr. 11';
        AddressStrDerNationen62Tok: Label 'Str. der Nationen 62';
        AddressStrget101bLbl: Label 'Strøget 101b';
        AddressStuttgarterplatz88Lbl: Label 'Stuttgarterplatz 88';
        AddressTalstrae3Lbl: Label 'Talstraße 3';
        AddressTalstrae4Lbl: Label 'Talstraße  4';
        AddressTeutoburgerstrasse5Lbl: Label 'Teutoburgerstrasse 5';
        AddressTextilweg8Lbl: Label 'Textilweg 8';
        AddressThringenweg789Lbl: Label 'Thüringenweg 789';
        AddressTiergartenstrasse12Tok: Label 'Tiergartenstraße 12';
        AddressTrierweg78Lbl: Label 'Trierweg 78';
        AddressVeitscherstr5Lbl: Label 'Veitscherstr. 5';
        AddressVogatsikouStr8Lbl: Label 'Vogatsikou Str. 8';
        AddressWagnerplatz456Lbl: Label 'Wagnerplatz 456';
        AddressWaldweg35Lbl: Label 'Waldweg 35';
        AddressWarschauerStrasse33Tok: Label 'Warschauer Straße 33';
        AddressWeimarweg56Lbl: Label 'Weimarweg 56';
        AddressWeselplatz2Lbl: Label 'Weselplatz 2';
        AddressWeserstrasse5Lbl: Label 'Weserstrasse 5';
        AddressWesternstr120Lbl: Label 'Westernstr. 120';
        AddressWettinerstrae181Lbl: Label 'Wettinerstraße 181';
        AddressWettinerstrasse18Tok: Label 'Wettinerstraße 18';
        AddressWettinerstrasse25Tok: Label 'Wettinerstraße 25';
        AddressWettinerstrasse35Tok: Label 'Wettinerstraße 35';
        AddressWiesbadenerstrasse12Lbl: Label 'Wiesbadenerstrasse 12';
        AddressWilmersdorferStrasse14Tok: Label 'Wilmersdorfer Straße 14';
        AddressWrzburgerstrasse15Lbl: Label 'Würzburgerstrasse 15';
        AddressWuppertalerplatz505Lbl: Label 'Wuppertalerplatz 505';
        AugustBebelStr201Lbl: Label 'August-Bebel-Straße 201';
        BornaerStrTok: Label 'BornaerStrasse', Locked = true;
        CityCLLeewardenLbl: Label 'CL Leewarden';
        CityLichtenvoordeLbl: Label 'Lichtenvoorde';
        CityMitterdorfLbl: Label 'Mitterdorf';
        CityNorderstedtLbl: Label 'Norderstedt';
        CityStralsundLbl: Label 'Stralsund';
        KarlLiebknechtStr456Lbl: Label 'Karl-Liebknecht-Straße 456';
        KoppenstrasseTok: Label 'Koppenstrasse';
        MarktplatzTok: Label 'Marktplatz';

        // === Countries ===
        AddressSauerlandring2Lbl: Label 'Sauerlandring 2';
        CityFriedlandLbl: Label 'Friedland';

        // === Miscellaneous ===
        Address14339ShinIIBuildTok: Label '143-39, Shin II Build.';
        Address22848JayangDongTok: Label '228-48 Jayang-Dong';
        Address23AJinrunBuildingNo6019Tok: Label '23-A, Jinrun Building, No. 6019';
        Address2Postfach104142Lbl: Label 'Postfach 104142';
        Address2RheinGalerieLbl: Label 'Rhein Galerie';
        AddressA165PreetViharTok: Label 'A-165, Preet Vihar';
        AddressA292OkhlaIndlTok: Label 'A-292, Okhla Indl.';
        AddressBahnhofLane4Lbl: Label 'Bahnhof Lane 4';
        AddressBayernring555Lbl: Label 'Bayernring 555';
        AddressBcsiu250Lbl: Label 'B''csi u. 250.';
        AddressBLbl: Label 'B';
        AddressBodenseepromenade5Lbl: Label 'Bodenseepromenade 5';
        AddressCivicCenterTok: Label 'Civic Center';
        AddressDobongGuTok: Label 'Dobong-Gu';
        AddressElbepromenade246Lbl: Label 'Elbepromenade 246';
        AddressElsassring8Lbl: Label 'Elsassring 8';
        AddressFischerring5Lbl: Label 'Fischerring 5';
        AddressFlensburgerring66Lbl: Label 'Flensburgerring 66';
        AddressFountainBusinessParkBuilding3Tok: Label 'Fountain Business Park - Building nr 3';
        AddressGuenesliBaglarMahTok: Label 'Günesli Baglar Mah.';
        AddressHafenCity88Lbl: Label 'Hafen City 88';
        AddressHarzring7Lbl: Label 'Harzring 7';
        AddressHauptbahnhof1Lbl: Label 'Hauptbahnhof 1';
        AddressHeegbarg17Lbl: Label 'Heegbarg 17';
        AddressHolm76Lbl: Label 'Holm 76';
        AddressHolsteinring12Lbl: Label 'Holsteinring 12';
        AddressHottingawei1aLbl: Label 'Hottingawei 1 a';
        AddressImBoesch104Tok: Label 'Im Bösch 104';
        AddressImSommerfeld18Lbl: Label 'Im Sommerfeld 18';
        AddressJuriGagarinRing1Tok: Label 'Juri-Gagarin-Ring 1';
        AddressKupferhof90Lbl: Label 'Kupferhof 90';
        AddressKurfrstendamm111Lbl: Label 'Kurfürstendamm 111';
        AddressKurfuerstendamm22Tok: Label 'Kurfürstendamm 22';
        AddressLbeckerring6Lbl: Label 'Lübeckerring 6';
        AddressMarkt5Lbl: Label 'Markt 5';
        AddressMuehlenkamp48Lbl: Label 'Muehlenkamp 48';
        AddressNeumarkt113Lbl: Label 'Neumarkt 113';
        AddressNeuschwansteinring23Lbl: Label 'Neuschwansteinring 23';
        AddressNeuschwansteinring7Lbl: Label 'Neuschwansteinring 7';
        AddressNieuwestad93Lbl: Label 'Nieuwestad 93';
        AddressNikolaiort56Lbl: Label 'Nikolaiort 56';
        AddressOsdorferLane2Lbl: Label 'Osdorfer Lane 2';
        AddressPlot47Sector7ATok: Label 'Plot 47, Sector 7-A';
        AddressPostfach106Tok: Label 'Postfach 106';
        AddressPostfach1169Lbl: Label 'Postfach 1169';
        AddressPostfach49Tok: Label 'Postfach 49';
        AddressPostfachPOBTok: Label 'Postfach P. O. B.';
        AddressPresovsko5Lbl: Label 'Presovsko 5';
        AddressReskaCesta14Tok: Label 'Reska Cesta 14';
        AddressRindermarkt8Lbl: Label 'Rindermarkt 8';
        AddressSchleswigHolsteinring55Lbl: Label 'Schleswig-Holsteinring 55';
        AddresssFashionHouseLbl: Label 's Fashion House';
        AddressSilkevej44Lbl: Label 'Silkevej 44';
        AddresssLbl: Label 's';
        AddressSophienblatt3Lbl: Label 'Sophienblatt 3';
        AddresssStyleHubGmbHLbl: Label 's Style Hub GmbH';
        AddressTeypuraCrowkMubarikPuTok: Label 'Teypura Chowk, Mubarik Pu';
        AddressTorvegade37Lbl: Label 'Torvegade 37';
        AddressVialeEFermi5Tok: Label 'Viale E. Fermi 5';
        AddressViaNegrelli6Tok: Label 'Via Negrelli 6';
        AddressViaRoma23Tok: Label 'Via Roma 23';
        AddressViaSantApolonia32Tok: Label 'Via Sant Apolonia 32';
        AddressXiguoTangnanTok: Label 'Xiguo, Tangnan';
        AddressXuangLu568Tok: Label 'Xuang Lu 568';
        AddressYatapDongPundangKuTok: Label 'Yatap-Dong, Pundang-Ku';
        CityAbtenauLbl: Label 'Abtenau';
        CityAlmeloLbl: Label 'Almelo';
        CityAnkhMorporkLbl: Label 'Ankh Morpork';
        CityAschaffenburgLbl: Label 'Aschaffenburg';
        CityAscherslebenLbl: Label 'Aschersleben';
        CityAsoloTVLbl: Label 'Asolo (TV)';
        CityAthenLbl: Label 'Athen';
        CityAugsburgLbl: Label 'Augsburg';
        CityBadHomburgLbl: Label 'Bad Homburg';
        CityBeijingLbl: Label 'Beijing';
        CityBergischGladbachLbl: Label 'Bergisch-Gladbach';
        CityBielefeldLbl: Label 'Bielefeld';
        CityBocholtLbl: Label 'Bocholt';
        CityBornemLbl: Label 'Bornem';
        CityBornovaIzmirLbl: Label 'Bornova-Izmir';
        CityBozenBolzanoLbl: Label 'Bozen-Bolzano';
        CityBrannenburgLbl: Label 'Brannenburg';
        CityBraunschweigLbl: Label 'Braunschweig';
        CityBremenLbl: Label 'Bremen';
        CityBrstadtLbl: Label 'Bärstadt';
        CityBuehlLbl: Label 'Buehl';
        CityChemnitzLbl: Label 'Chemnitz';
        CityColdrerioLbl: Label 'Coldrerio';
        CityDahlwitzHoppegartenLbl: Label ' Dahlwitz-Hoppegarten';
        CityDarscheidLbl: Label 'Darscheid';
        CityDessauLbl: Label 'Dessau';
        CityDhakaLbl: Label 'Dhaka';
        CityDornstadtLbl: Label 'Dornstadt';
        CityDortmundLbl: Label 'Dortmund';
        CityDrenLbl: Label 'Düren';
        CityDsseldorfLbl: Label 'Düsseldorf';
        CityDuesseldorfLbl: Label 'Duesseldorf';
        CityErfurtLbl: Label 'Erfurt';
        CityErlangenLbl: Label 'Erlangen';
        CityEsbjergLbl: Label 'Esbjerg';
        CityEschweilerLbl: Label 'Eschweiler';
        CityEssenLbl: Label 'Essen';
        CityFeldkirchenDonauLbl: Label 'Feldkirchen/Donau';
        CityFlensburgLbl: Label 'Flensburg';
        CityForchheimLbl: Label 'Forchheim';
        CityFrankfurtMainLbl: Label 'Frankfurt/Main';
        CityFuldaLbl: Label 'Fulda';
        CityGelsenkirchenLbl: Label 'Gelsenkirchen';
        CityGieenLbl: Label 'Gießen';
        CityGiessenLbl: Label 'Giessen';
        CityGlauchauLbl: Label 'Glauchau';
        CityGnthersdorfLbl: Label 'Günthersdorf';
        CityGoeppingenLbl: Label 'Goeppingen';
        CityGoettingenLbl: Label 'Goettingen';
        CityGrazLbl: Label 'Graz';
        CityGttingenLbl: Label 'Göttingen';
        CityHagenLbl: Label 'Hagen';
        CityHalleSaaleLbl: Label 'Halle/Saale';
        CityHammLbl: Label 'Hamm';
        CityHanauLbl: Label 'Hanau';
        CityHannoverLbl: Label 'Hannover';
        CityHildenLbl: Label 'Hilden';
        CityHomburgLbl: Label 'Homburg';
        CityHrthLbl: Label 'Hürth';
        CityHunenbergLbl: Label 'Hünenberg';
        CityInnsbruckLbl: Label 'Innsbruck';
        CityKainischLbl: Label 'Kainisch';
        CityKaiserslauternLbl: Label 'Kaiserslautern';
        CityKaprunLbl: Label 'Kaprun';
        CityKarachiLbl: Label 'Karachi';
        CityKarlsruheLbl: Label 'Karlsruhe';
        CityKasselLbl: Label 'Kassel';
        CityKbenhavnLbl: Label 'København Ø';
        CityKenzingenLbl: Label 'Kenzingen';
        CityKielLbl: Label 'Kiel';
        CityKlnLbl: Label 'Köln';
        CityKoblenzLbl: Label 'Koblenz';
        CityKocevjeLbl: Label 'Kocevje';
        CityKrumbachLbl: Label 'Krumbach';
        CityKufsteinLbl: Label 'Kufstein';
        CityKyungkiDoLbl: Label 'Kyungki-Do';
        CityLahoreLbl: Label 'Lahore';
        CityLangenfeldLbl: Label 'Langenfeld';
        CityLangenLbl: Label 'Langen';
        CityLbeckLbl: Label 'Lübeck';
        CityLeverkusenLbl: Label 'Leverkusen';
        CityLiebertwolkwitzLbl: Label 'Liebertwolkwitz';
        CityLinzLbl: Label 'Linz';
        CityLneburgLbl: Label 'Lüneburg';
        CityLnenLbl: Label 'Lünen';
        CityLondonW86NALbl: Label 'London W8 6 NA';
        CityLudwigshafenLbl: Label 'Ludwigshafen';
        CityLuedinghausenLbl: Label 'Luedinghausen';
        CityMaasmechelenLbl: Label 'Maasmechelen';
        CityMagdeburgLbl: Label 'Magdeburg';
        CityMainzLbl: Label 'Mainz';
        CityMannheimLbl: Label 'Mannheim';
        CityMhlheimLbl: Label 'Mühlheim';
        CityMnchengladbachLbl: Label 'Mönchengladbach';
        CityMnchenLbl: Label 'München';
        CityMnsterLbl: Label 'Münster';
        CityMontemurloPoLbl: Label 'Montemurlo PO';
        CityMuenchenLbl: Label 'Muenchen';
        CityMuensterLbl: Label 'Muenster';
        CityMusterortLbl: Label 'Musterort';
        CityMusterstadtLbl: Label 'Musterstadt';
        CityNeuDelhiLbl: Label 'Neu-Delhi';
        CityNeuIsenburgLbl: Label 'Neu Isenburg';
        CityNeunkirchenLbl: Label 'Neunkirchen';
        CityNeussLbl: Label 'Neuss';
        CityNeuWulmstorfLbl: Label 'Neu Wulmstorf';
        CityNrnbergLbl: Label 'Nürnberg';
        CityNum04289Lbl: Label '04289';
        CityNum04299Lbl: Label '04299';
        CityNussdorfLbl: Label 'Nussdorf';
        CityOberhausenLbl: Label 'Oberhausen';
        CityOeldeLbl: Label 'Oelde';
        CityOffenburgLbl: Label 'Offenburg';
        CityOsnabrckLbl: Label 'Osnabrück';
        CityPaderbornLbl: Label 'Paderborn';
        CityPilsenLbl: Label 'Pilsen';
        CityPotsdamLbl: Label 'Potsdam';
        CityRahdenLbl: Label 'Rahden';
        CityRecklinghausenLbl: Label 'Recklinghausen';
        CityRegensburgLbl: Label 'Regensburg';
        CityReinbekLbl: Label 'Reinbek';
        CityRoemhildLbl: Label 'Roemhild';
        CityRosenheimLbl: Label 'Rosenheim';
        CityRostockLbl: Label 'Rostock';
        CitySaarbrckenLbl: Label 'Saarbrücken';
        CitySaarlouisLbl: Label 'Saarlouis';
        CitySalzburgLbl: Label 'Salzburg';
        CitySchenefeldHolsteinLbl: Label 'Schenefeld/Holstein';
        CitySchweinfurtLbl: Label 'Schweinfurt';
        CitySeoulLbl: Label 'Seoul';
        CityShenZhenLbl: Label 'Shen Zhen';
        CitySialkotLbl: Label 'Sialkot';
        CitySiegburgLbl: Label 'Siegburg';
        CitySiegenLbl: Label 'Siegen';
        CitySindelfingenLbl: Label 'Sindelfingen';
        CitySolingenLbl: Label 'Solingen';
        CityStMoritzLbl: Label '0  St.Moritz';
        CitySulzbachTaunusLbl: Label 'Sulzbach/Taunus';
        CityTahlheimLbl: Label 'Tahlheim';
        CityThessalonikiLbl: Label 'Thessaloniki';
        CityTraunLbl: Label 'Traun';
        CityTrierLbl: Label 'Trier';
        CityTroisdorfLbl: Label 'Troisdorf';
        CityTuttlingenLbl: Label 'Tuttlingen';
        CityUlmLbl: Label 'Ulm';
        CityUnnaLbl: Label 'Unna';
        CityUntergriesbachLbl: Label 'Untergriesbach';
        CityViernheimLbl: Label 'Viernheim';
        CityWeiterstadtLbl: Label 'Weiterstadt';
        CityWiesbadenLbl: Label 'Wiesbaden';
        CityWildauLbl: Label 'Wildau';
        CityWissenLbl: Label 'Wissen';
        CityWolfenbuettelLbl: Label 'Wolfenbuettel';
        CityWommelsLbl: Label 'Wommels';
        CityWrzburgLbl: Label 'Würzburg';
        CityWuppertalLbl: Label 'Wuppertal';
        CityZhejiangLbl: Label 'Zhejiang';
        CityZhuhaiLbl: Label 'Zhuhai';
        CityZoetermeerLbl: Label 'Zoetermeer';
        CityZuerichLbl: Label 'Zuerich';
        CityZwickauLbl: Label 'Zwickau';
        FrankfurtAmMainLbl: Label 'FrankfurtAmMain';
        HalleSaaleLbl: Label 'HalleSaale';
        MarktTok: Label 'Markt';
        NeumarktTok: Label 'Neumarkt';
        PrinzipalmarktTok: Label 'Prinzipalmarkt', Locked = true;

    var
        Address2GutenbergPlatz6Lbl: Label 'Gutenbergplatz 6';
        Address2SchoenHauserAllee18Lbl: Label 'Schönhauser Allee 18';
        Address2GalileiStraat10Lbl: Label 'Galileistraat 10-7131 PE';
        Address2CVanKerckhovenLbl: Label 'C. VanKerckhovenstraat 110';
        Address2PlotNo46Sector78Lbl: Label 'Plot.No. 46  Sector 7-8';
        Address2ShennanRoadLbl: Label 'Shennan Road';
        Address2YalcinKoresCadLbl: Label 'Yalcin Kores Cad.';
        Address2TanneryZoneKorangiLbl: Label 'Tannery Zone, Korangi Ind.Area';
        Address2Postfach4524Lbl: Label 'Postfach 4524';
        Address2UniversiteCad3741Lbl: Label 'Universite Cad. 374/1';
        Address2SamsungDongKangLbl: Label 'Samsung Dong, Kang Nam-Gu';
        Address2AreaPhase1Lbl: Label 'Area Phase - I';
        Address2HaidanDistrictLbl: Label 'Haidan District';
        Address26FloorHainingLbl: Label '6 Floor, Haining';
        Address2GovindpuriLbl: Label 'Govindpuri';
        Address2YangJae2DongLbl: Label 'Yang-Jae 2Dong';
        Address2SeongNamCityLbl: Label 'Seong Nam City';
        Address2MuradiaRoadModelTownLbl: Label 'Muradia Road, Model Town';
    // === Cities ===

    // === Cities ===

    procedure GetAddressBerlinerAllee5aLbl(): Text[100]
    begin
        exit(AddressBerlinerAllee5aLbl);
    end;

    procedure GetAddressBerlinerplatz333Lbl(): Text[100]
    begin
        exit(AddressBerlinerplatz333Lbl);
    end;

    procedure GetAddressDresdenerstrasse90Lbl(): Text[100]
    begin
        exit(AddressDresdenerstrasse90Lbl);
    end;

    procedure GetAddressFrankfurterplatz4Lbl(): Text[100]
    begin
        exit(AddressFrankfurterplatz4Lbl);
    end;

    procedure GetAddressHeidelbergweg321Lbl(): Text[100]
    begin
        exit(AddressHeidelbergweg321Lbl);
    end;

    procedure GetAddressNingboRoad231cTok(): Text[100]
    begin
        exit(AddressNingboRoad231cTok);
    end;

    procedure GetAddressOldenburgerweg23Lbl(): Text[100]
    begin
        exit(AddressOldenburgerweg23Lbl);
    end;

    procedure GetAddressStuttgarterplatz88Lbl(): Text[100]
    begin
        exit(AddressStuttgarterplatz88Lbl);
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

    procedure GetCityHalleSaaleLbl(): Text[30]
    begin
        exit(CityHalleSaaleLbl);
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

    procedure GetPostCodeChemnitzerstr456Tok(): Code[20]
    begin
        exit(PostCodeChemnitzerstr456Tok);
    end;

    procedure GetPostCodecsiu250Tok(): Code[20]
    begin
        exit(PostCodecsiu250Tok);
    end;

    procedure GetPostCodeDE20097Tok(): Code[20]
    begin
        exit(PostCodeDE20097Tok);
    end;

    procedure GetPostCodeDK2100Tok(): Code[20]
    begin
        exit(PostCodeDK2100Tok);
    end;

    procedure GetPostCodeFischerring5Tok(): Code[20]
    begin
        exit(PostCodeFischerring5Tok);
    end;

    procedure GetPostCodeMarktplatz27Tok(): Code[20]
    begin
        exit(PostCodeMarktplatz27Tok);
    end;

    procedure GetPostCodeNum01069Tok(): Code[20]
    begin
        exit(PostCodeNum01069Tok);
    end;

    procedure GetPostCodeNum012345Tok(): Code[20]
    begin
        exit(PostCodeNum012345Tok);
    end;

    procedure GetPostCodeNum04109Tok(): Code[20]
    begin
        exit(PostCodeNum04109Tok);
    end;

    procedure GetPostCodeNum04228Tok(): Code[20]
    begin
        exit(PostCodeNum04228Tok);
    end;

    procedure GetPostCodeNum04229Tok(): Code[20]
    begin
        exit(PostCodeNum04229Tok);
    end;

    procedure GetPostCodeNum04288Tok(): Code[20]
    begin
        exit(PostCodeNum04288Tok);
    end;

    procedure GetPostCodeNum04289Tok(): Code[20]
    begin
        exit(PostCodeNum04289Tok);
    end;

    procedure GetPostCodeNum04299Tok(): Code[20]
    begin
        exit(PostCodeNum04299Tok);
    end;

    procedure GetPostCodeNum04315Tok(): Code[20]
    begin
        exit(PostCodeNum04315Tok);
    end;

    procedure GetPostCodeNum06108Tok(): Code[20]
    begin
        exit(PostCodeNum06108Tok);
    end;

    procedure GetPostCodeNum06254Tok(): Code[20]
    begin
        exit(PostCodeNum06254Tok);
    end;

    procedure GetPostCodeNum06844Tok(): Code[20]
    begin
        exit(PostCodeNum06844Tok);
    end;

    procedure GetPostCodeNum09111Tok(): Code[20]
    begin
        exit(PostCodeNum09111Tok);
    end;

    procedure GetPostCodeNum10115Tok(): Code[20]
    begin
        exit(PostCodeNum10115Tok);
    end;

    procedure GetPostCodeNum10117Tok(): Code[20]
    begin
        exit(PostCodeNum10117Tok);
    end;

    procedure GetPostCodeNum10627Tok(): Code[20]
    begin
        exit(PostCodeNum10627Tok);
    end;

    procedure GetPostCodeNum10789Tok(): Code[20]
    begin
        exit(PostCodeNum10789Tok);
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

    procedure GetPostCodeNum12351Tok(): Code[20]
    begin
        exit(PostCodeNum12351Tok);
    end;

    procedure GetPostCodeNum12679Tok(): Code[20]
    begin
        exit(PostCodeNum12679Tok);
    end;

    procedure GetPostCodeNum13364Tok(): Code[20]
    begin
        exit(PostCodeNum13364Tok);
    end;

    procedure GetPostCodeNum13581Tok(): Code[20]
    begin
        exit(PostCodeNum13581Tok);
    end;

    procedure GetPostCodeNum14480Tok(): Code[20]
    begin
        exit(PostCodeNum14480Tok);
    end;

    procedure GetPostCodeNum15363Tok(): Code[20]
    begin
        exit(PostCodeNum15363Tok);
    end;

    procedure GetPostCodeNum15745Tok(): Code[20]
    begin
        exit(PostCodeNum15745Tok);
    end;

    procedure GetPostCodeNum18055Tok(): Code[20]
    begin
        exit(PostCodeNum18055Tok);
    end;

    procedure GetPostCodeNum18439Tok(): Code[20]
    begin
        exit(PostCodeNum18439Tok);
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

    procedure GetPostCodeNum21029Tok(): Code[20]
    begin
        exit(PostCodeNum21029Tok);
    end;

    procedure GetPostCodeNum21073Tok(): Code[20]
    begin
        exit(PostCodeNum21073Tok);
    end;

    procedure GetPostCodeNum21335Tok(): Code[20]
    begin
        exit(PostCodeNum21335Tok);
    end;

    procedure GetPostCodeNum21465Tok(): Code[20]
    begin
        exit(PostCodeNum21465Tok);
    end;

    procedure GetPostCodeNum22041Tok(): Code[20]
    begin
        exit(PostCodeNum22041Tok);
    end;

    procedure GetPostCodeNum22391Tok(): Code[20]
    begin
        exit(PostCodeNum22391Tok);
    end;

    procedure GetPostCodeNum22609Tok(): Code[20]
    begin
        exit(PostCodeNum22609Tok);
    end;

    procedure GetPostCodeNum22850Tok(): Code[20]
    begin
        exit(PostCodeNum22850Tok);
    end;

    procedure GetPostCodeNum23552Tok(): Code[20]
    begin
        exit(PostCodeNum23552Tok);
    end;

    procedure GetPostCodeNum24103Tok(): Code[20]
    begin
        exit(PostCodeNum24103Tok);
    end;

    procedure GetPostCodeNum24937Tok(): Code[20]
    begin
        exit(PostCodeNum24937Tok);
    end;

    procedure GetPostCodeNum2723RTTok(): Code[20]
    begin
        exit(PostCodeNum2723RTTok);
    end;

    procedure GetPostCodeNum28195Tok(): Code[20]
    begin
        exit(PostCodeNum28195Tok);
    end;

    procedure GetPostCodeNum292929Tok(): Code[20]
    begin
        exit(PostCodeNum292929Tok);
    end;

    procedure GetPostCodeNum29292Tok(): Code[20]
    begin
        exit(PostCodeNum29292Tok);
    end;

    procedure GetPostCodeNum30159Tok(): Code[20]
    begin
        exit(PostCodeNum30159Tok);
    end;

    procedure GetPostCodeNum33098Tok(): Code[20]
    begin
        exit(PostCodeNum33098Tok);
    end;

    procedure GetPostCodeNum33602Tok(): Code[20]
    begin
        exit(PostCodeNum33602Tok);
    end;

    procedure GetPostCodeNum34117Tok(): Code[20]
    begin
        exit(PostCodeNum34117Tok);
    end;

    procedure GetPostCodeNum35390Tok(): Code[20]
    begin
        exit(PostCodeNum35390Tok);
    end;

    procedure GetPostCodeNum37073Tok(): Code[20]
    begin
        exit(PostCodeNum37073Tok);
    end;

    procedure GetPostCodeNum38100Tok(): Code[20]
    begin
        exit(PostCodeNum38100Tok);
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

    procedure GetPostCodeNum40244Tok(): Code[20]
    begin
        exit(PostCodeNum40244Tok);
    end;

    procedure GetPostCodeNum40721Tok(): Code[20]
    begin
        exit(PostCodeNum40721Tok);
    end;

    procedure GetPostCodeNum40764Tok(): Code[20]
    begin
        exit(PostCodeNum40764Tok);
    end;

    procedure GetPostCodeNum41061Tok(): Code[20]
    begin
        exit(PostCodeNum41061Tok);
    end;

    procedure GetPostCodeNum41460Tok(): Code[20]
    begin
        exit(PostCodeNum41460Tok);
    end;

    procedure GetPostCodeNum42103Tok(): Code[20]
    begin
        exit(PostCodeNum42103Tok);
    end;

    procedure GetPostCodeNum42651Tok(): Code[20]
    begin
        exit(PostCodeNum42651Tok);
    end;

    procedure GetPostCodeNum43383Tok(): Code[20]
    begin
        exit(PostCodeNum43383Tok);
    end;

    procedure GetPostCodeNum44137Tok(): Code[20]
    begin
        exit(PostCodeNum44137Tok);
    end;

    procedure GetPostCodeNum44532Tok(): Code[20]
    begin
        exit(PostCodeNum44532Tok);
    end;

    procedure GetPostCodeNum45127Tok(): Code[20]
    begin
        exit(PostCodeNum45127Tok);
    end;

    procedure GetPostCodeNum45133Tok(): Code[20]
    begin
        exit(PostCodeNum45133Tok);
    end;

    procedure GetPostCodeNum45472Tok(): Code[20]
    begin
        exit(PostCodeNum45472Tok);
    end;

    procedure GetPostCodeNum45657Tok(): Code[20]
    begin
        exit(PostCodeNum45657Tok);
    end;

    procedure GetPostCodeNum46047Tok(): Code[20]
    begin
        exit(PostCodeNum46047Tok);
    end;

    procedure GetPostCodeNum46395Tok(): Code[20]
    begin
        exit(PostCodeNum46395Tok);
    end;

    procedure GetPostCodeNum48143Tok(): Code[20]
    begin
        exit(PostCodeNum48143Tok);
    end;

    procedure GetPostCodeNum49074Tok(): Code[20]
    begin
        exit(PostCodeNum49074Tok);
    end;

    procedure GetPostCodeNum49293Tok(): Code[20]
    begin
        exit(PostCodeNum49293Tok);
    end;

    procedure GetPostCodeNum5020Tok(): Code[20]
    begin
        exit(PostCodeNum5020Tok);
    end;

    procedure GetPostCodeNum50354Tok(): Code[20]
    begin
        exit(PostCodeNum50354Tok);
    end;

    procedure GetPostCodeNum50667Tok(): Code[20]
    begin
        exit(PostCodeNum50667Tok);
    end;

    procedure GetPostCodeNum51373Tok(): Code[20]
    begin
        exit(PostCodeNum51373Tok);
    end;

    procedure GetPostCodeNum51465Tok(): Code[20]
    begin
        exit(PostCodeNum51465Tok);
    end;

    procedure GetPostCodeNum52249Tok(): Code[20]
    begin
        exit(PostCodeNum52249Tok);
    end;

    procedure GetPostCodeNum52349Tok(): Code[20]
    begin
        exit(PostCodeNum52349Tok);
    end;

    procedure GetPostCodeNum53840Tok(): Code[20]
    begin
        exit(PostCodeNum53840Tok);
    end;

    procedure GetPostCodeNum54290Tok(): Code[20]
    begin
        exit(PostCodeNum54290Tok);
    end;

    procedure GetPostCodeNum5441Tok(): Code[20]
    begin
        exit(PostCodeNum5441Tok);
    end;

    procedure GetPostCodeNum55116Tok(): Code[20]
    begin
        exit(PostCodeNum55116Tok);
    end;

    procedure GetPostCodeNum56068Tok(): Code[20]
    begin
        exit(PostCodeNum56068Tok);
    end;

    procedure GetPostCodeNum57072Tok(): Code[20]
    begin
        exit(PostCodeNum57072Tok);
    end;

    procedure GetPostCodeNum58585Tok(): Code[20]
    begin
        exit(PostCodeNum58585Tok);
    end;

    procedure GetPostCodeNum59065Tok(): Code[20]
    begin
        exit(PostCodeNum59065Tok);
    end;

    procedure GetPostCodeNum59423Tok(): Code[20]
    begin
        exit(PostCodeNum59423Tok);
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

    procedure GetPostCodeNum60327Tok(): Code[20]
    begin
        exit(PostCodeNum60327Tok);
    end;

    procedure GetPostCodeNum60388Tok(): Code[20]
    begin
        exit(PostCodeNum60388Tok);
    end;

    procedure GetPostCodeNum60439Tok(): Code[20]
    begin
        exit(PostCodeNum60439Tok);
    end;

    procedure GetPostCodeNum61348Tok(): Code[20]
    begin
        exit(PostCodeNum61348Tok);
    end;

    procedure GetPostCodeNum63205Tok(): Code[20]
    begin
        exit(PostCodeNum63205Tok);
    end;

    procedure GetPostCodeNum63263Tok(): Code[20]
    begin
        exit(PostCodeNum63263Tok);
    end;

    procedure GetPostCodeNum63450Tok(): Code[20]
    begin
        exit(PostCodeNum63450Tok);
    end;

    procedure GetPostCodeNum63739Tok(): Code[20]
    begin
        exit(PostCodeNum63739Tok);
    end;

    procedure GetPostCodeNum64331Tok(): Code[20]
    begin
        exit(PostCodeNum64331Tok);
    end;

    procedure GetPostCodeNum65183Tok(): Code[20]
    begin
        exit(PostCodeNum65183Tok);
    end;

    procedure GetPostCodeNum65185Tok(): Code[20]
    begin
        exit(PostCodeNum65185Tok);
    end;

    procedure GetPostCodeNum65843Tok(): Code[20]
    begin
        exit(PostCodeNum65843Tok);
    end;

    procedure GetPostCodeNum66111Tok(): Code[20]
    begin
        exit(PostCodeNum66111Tok);
    end;

    procedure GetPostCodeNum66424Tok(): Code[20]
    begin
        exit(PostCodeNum66424Tok);
    end;

    procedure GetPostCodeNum66538Tok(): Code[20]
    begin
        exit(PostCodeNum66538Tok);
    end;

    procedure GetPostCodeNum66740Tok(): Code[20]
    begin
        exit(PostCodeNum66740Tok);
    end;

    procedure GetPostCodeNum67061Tok(): Code[20]
    begin
        exit(PostCodeNum67061Tok);
    end;

    procedure GetPostCodeNum67655Tok(): Code[20]
    begin
        exit(PostCodeNum67655Tok);
    end;

    procedure GetPostCodeNum68161Tok(): Code[20]
    begin
        exit(PostCodeNum68161Tok);
    end;

    procedure GetPostCodeNum68519Tok(): Code[20]
    begin
        exit(PostCodeNum68519Tok);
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

    procedure GetPostCodeNum80997Tok(): Code[20]
    begin
        exit(PostCodeNum80997Tok);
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

    procedure GetPostCodeNum89073Tok(): Code[20]
    begin
        exit(PostCodeNum89073Tok);
    end;

    procedure GetPostCodeNum8984Tok(): Code[20]
    begin
        exit(PostCodeNum8984Tok);
    end;

    procedure GetPostCodeNum90402Tok(): Code[20]
    begin
        exit(PostCodeNum90402Tok);
    end;

    procedure GetPostCodeNum91052Tok(): Code[20]
    begin
        exit(PostCodeNum91052Tok);
    end;

    procedure GetPostCodeNum94242Tok(): Code[20]
    begin
        exit(PostCodeNum94242Tok);
    end;

    procedure GetPostCodeNum97070Tok(): Code[20]
    begin
        exit(PostCodeNum97070Tok);
    end;

    procedure GetPostCodeNum98765Tok(): Code[20]
    begin
        exit(PostCodeNum98765Tok);
    end;

    procedure GetPostCodeNum9900Tok(): Code[20]
    begin
        exit(PostCodeNum9900Tok);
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

    procedure GetAddressAlterDorfweg44Lbl(): Text[100]
    begin
        exit(AddressAlterDorfweg44Lbl);
    end;

    procedure GetAddressAugsburgallee8Lbl(): Text[100]
    begin
        exit(AddressAugsburgallee8Lbl);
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

    procedure GetAddressBeethovenallee95Lbl(): Text[100]
    begin
        exit(AddressBeethovenallee95Lbl);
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

    procedure GetAddressBismarckallee67Lbl(): Text[100]
    begin
        exit(AddressBismarckallee67Lbl);
    end;

    procedure GetAddressBismarckplatz3Tok(): Text[100]
    begin
        exit(AddressBismarckplatz3Tok);
    end;

    procedure GetAddressBismarckstrae17Lbl(): Text[100]
    begin
        exit(AddressBismarckstrae17Lbl);
    end;

    procedure GetAddressBismarckstrae4cLbl(): Text[100]
    begin
        exit(AddressBismarckstrae4cLbl);
    end;

    procedure GetAddressBonnerplatz4Lbl(): Text[100]
    begin
        exit(AddressBonnerplatz4Lbl);
    end;

    procedure GetAddressBonnerstrasse46Lbl(): Text[100]
    begin
        exit(AddressBonnerstrasse46Lbl);
    end;

    procedure GetAddressBornaerStrae20Lbl(): Text[100]
    begin
        exit(AddressBornaerStrae20Lbl);
    end;

    procedure GetAddressBrandenburgerstrasse12Lbl(): Text[100]
    begin
        exit(AddressBrandenburgerstrasse12Lbl);
    end;

    procedure GetAddressBrckenstrae6Lbl(): Text[100]
    begin
        exit(AddressBrckenstrae6Lbl);
    end;

    procedure GetAddressBrechtgasse555Lbl(): Text[100]
    begin
        exit(AddressBrechtgasse555Lbl);
    end;

    procedure GetAddressBremerplatz44Lbl(): Text[100]
    begin
        exit(AddressBremerplatz44Lbl);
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

    procedure GetAddressChemnitzerstr456Lbl(): Text[100]
    begin
        exit(AddressChemnitzerstr456Lbl);
    end;

    procedure GetAddressChemnitzerstrasse7Lbl(): Text[100]
    begin
        exit(AddressChemnitzerstrasse7Lbl);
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

    procedure GetAddressEinsteinweg4Lbl(): Text[100]
    begin
        exit(AddressEinsteinweg4Lbl);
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

    procedure GetAddressErfurtallee1Lbl(): Text[100]
    begin
        exit(AddressErfurtallee1Lbl);
    end;

    procedure GetAddressFeldweg2Lbl(): Text[100]
    begin
        exit(AddressFeldweg2Lbl);
    end;

    procedure GetAddressFinkenweg321Lbl(): Text[100]
    begin
        exit(AddressFinkenweg321Lbl);
    end;

    procedure GetAddressFriedenstrae33Lbl(): Text[100]
    begin
        exit(AddressFriedenstrae33Lbl);
    end;

    procedure GetAddressFriedrichstrasse28Tok(): Text[100]
    begin
        exit(AddressFriedrichstrasse28Tok);
    end;

    procedure GetAddressFriedrichstrasse555Lbl(): Text[100]
    begin
        exit(AddressFriedrichstrasse555Lbl);
    end;

    procedure GetAddressFriedrichstrasse789Lbl(): Text[100]
    begin
        exit(AddressFriedrichstrasse789Lbl);
    end;

    procedure GetAddressFuldastrasse11Lbl(): Text[100]
    begin
        exit(AddressFuldastrasse11Lbl);
    end;

    procedure GetAddressFuldastrasse49Lbl(): Text[100]
    begin
        exit(AddressFuldastrasse49Lbl);
    end;

    procedure GetAddressGartenstrae3Lbl(): Text[100]
    begin
        exit(AddressGartenstrae3Lbl);
    end;

    procedure GetAddressGartenweg11Lbl(): Text[100]
    begin
        exit(AddressGartenweg11Lbl);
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

    procedure GetAddressGoebbelsplatz246Lbl(): Text[100]
    begin
        exit(AddressGoebbelsplatz246Lbl);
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

    procedure GetAddressGoethestrasse66Lbl(): Text[100]
    begin
        exit(AddressGoethestrasse66Lbl);
    end;

    procedure GetAddressGrneStraе99Lbl(): Text[100]
    begin
        exit(AddressGrneStraе99Lbl);
    end;

    procedure GetAddressGttingenallee909Lbl(): Text[100]
    begin
        exit(AddressGttingenallee909Lbl);
    end;

    procedure GetAddressGutenbergplatz22Lbl(): Text[100]
    begin
        exit(AddressGutenbergplatz22Lbl);
    end;

    procedure GetAddressGutenbergplatz6Tok(): Text[100]
    begin
        exit(AddressGutenbergplatz6Tok);
    end;

    procedure GetAddressGutenbergstrasse567Lbl(): Text[100]
    begin
        exit(AddressGutenbergstrasse567Lbl);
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

    procedure GetAddressHanauweg16Lbl(): Text[100]
    begin
        exit(AddressHanauweg16Lbl);
    end;

    procedure GetAddressHansBredowStr8Lbl(): Text[100]
    begin
        exit(AddressHansBredowStr8Lbl);
    end;

    procedure GetAddressHansestrasse789Lbl(): Text[100]
    begin
        exit(AddressHansestrasse789Lbl);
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

    procedure GetAddressHeilbronnerstrasse11Lbl(): Text[100]
    begin
        exit(AddressHeilbronnerstrasse11Lbl);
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

    procedure GetAddressHumboldtplatz456Lbl(): Text[100]
    begin
        exit(AddressHumboldtplatz456Lbl);
    end;

    procedure GetAddressHumboldtstrae63Lbl(): Text[100]
    begin
        exit(AddressHumboldtstrae63Lbl);
    end;

    procedure GetAddressHumboldtstrasse11Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse11Tok);
    end;

    procedure GetAddressHumboldtstrasse123Lbl(): Text[100]
    begin
        exit(AddressHumboldtstrasse123Lbl);
    end;

    procedure GetAddressHumboldtstrasse14Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse14Tok);
    end;

    procedure GetAddressHumboldtstrasse32Tok(): Text[100]
    begin
        exit(AddressHumboldtstrasse32Tok);
    end;

    procedure GetAddressJenaerplatz20Lbl(): Text[100]
    begin
        exit(AddressJenaerplatz20Lbl);
    end;

    procedure GetAddressJenaerplatz31Lbl(): Text[100]
    begin
        exit(AddressJenaerplatz31Lbl);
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

    procedure GetAddressKarlMarxAllee789Lbl(): Text[100]
    begin
        exit(AddressKarlMarxAllee789Lbl);
    end;

    procedure GetAddressKarlMarxStrasse25Tok(): Text[100]
    begin
        exit(AddressKarlMarxStrasse25Tok);
    end;

    procedure GetAddressKarlsruherweg77Lbl(): Text[100]
    begin
        exit(AddressKarlsruherweg77Lbl);
    end;

    procedure GetAddressKarmarschstr5Lbl(): Text[100]
    begin
        exit(AddressKarmarschstr5Lbl);
    end;

    procedure GetAddressKasselstrasse27Lbl(): Text[100]
    begin
        exit(AddressKasselstrasse27Lbl);
    end;

    procedure GetAddressKielstrasse3Lbl(): Text[100]
    begin
        exit(AddressKielstrasse3Lbl);
    end;

    procedure GetAddressKirchenstr2Lbl(): Text[100]
    begin
        exit(AddressKirchenstr2Lbl);
    end;

    procedure GetAddressKirchstrae456Lbl(): Text[100]
    begin
        exit(AddressKirchstrae456Lbl);
    end;

    procedure GetAddressKirchstrae80Lbl(): Text[100]
    begin
        exit(AddressKirchstrae80Lbl);
    end;

    procedure GetAddressKnigsallee9Lbl(): Text[100]
    begin
        exit(AddressKnigsallee9Lbl);
    end;

    procedure GetAddressKnigsplatz789Lbl(): Text[100]
    begin
        exit(AddressKnigsplatz789Lbl);
    end;

    procedure GetAddressKnigstrae22Lbl(): Text[100]
    begin
        exit(AddressKnigstrae22Lbl);
    end;

    procedure GetAddressKoblenzerweg71Lbl(): Text[100]
    begin
        exit(AddressKoblenzerweg71Lbl);
    end;

    procedure GetAddressKrpelinerStr7Lbl(): Text[100]
    begin
        exit(AddressKrpelinerStr7Lbl);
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

    procedure GetAddressLindenallee456Lbl(): Text[100]
    begin
        exit(AddressLindenallee456Lbl);
    end;

    procedure GetAddressLindenstrae1Lbl(): Text[100]
    begin
        exit(AddressLindenstrae1Lbl);
    end;

    procedure GetAddressLneburgerweg15Lbl(): Text[100]
    begin
        exit(AddressLneburgerweg15Lbl);
    end;

    procedure GetAddressLudgeristr56Lbl(): Text[100]
    begin
        exit(AddressLudgeristr56Lbl);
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

    procedure GetAddressMagdeburgerstrasse78Lbl(): Text[100]
    begin
        exit(AddressMagdeburgerstrasse78Lbl);
    end;

    procedure GetAddressMainzerstrasse789Lbl(): Text[100]
    begin
        exit(AddressMainzerstrasse789Lbl);
    end;

    procedure GetAddressMannheimerstrasse56Lbl(): Text[100]
    begin
        exit(AddressMannheimerstrasse56Lbl);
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

    procedure GetAddressMecklenburgerplatz22Lbl(): Text[100]
    begin
        exit(AddressMecklenburgerplatz22Lbl);
    end;

    procedure GetAddressMhlenweg1501Lbl(): Text[100]
    begin
        exit(AddressMhlenweg1501Lbl);
    end;

    procedure GetAddressMnchnerstrasse404Lbl(): Text[100]
    begin
        exit(AddressMnchnerstrasse404Lbl);
    end;

    procedure GetAddressMnckebergStr123Lbl(): Text[100]
    begin
        exit(AddressMnckebergStr123Lbl);
    end;

    procedure GetAddressMnckebergStreet1Lbl(): Text[100]
    begin
        exit(AddressMnckebergStreet1Lbl);
    end;

    procedure GetAddressModehausstrasse101Lbl(): Text[100]
    begin
        exit(AddressModehausstrasse101Lbl);
    end;

    procedure GetAddressModestrae12Lbl(): Text[100]
    begin
        exit(AddressModestrae12Lbl);
    end;

    procedure GetAddressMozartplatz123Lbl(): Text[100]
    begin
        exit(AddressMozartplatz123Lbl);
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

    procedure GetAddressMozartweg56Lbl(): Text[100]
    begin
        exit(AddressMozartweg56Lbl);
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

    procedure GetAddressNonnenstrae34Lbl(): Text[100]
    begin
        exit(AddressNonnenstrae34Lbl);
    end;

    procedure GetAddressNrnbergerplatz341Lbl(): Text[100]
    begin
        exit(AddressNrnbergerplatz341Lbl);
    end;

    procedure GetAddressNum10GGlamourStrNFashionLbl(): Text[100]
    begin
        exit(AddressNum10GGlamourStrNFashionLbl);
    end;

    procedure GetAddressOberhausenplatz74Lbl(): Text[100]
    begin
        exit(AddressOberhausenplatz74Lbl);
    end;

    procedure GetAddressObernstrLbl(): Text[100]
    begin
        exit(AddressObernstrLbl);
    end;

    procedure GetAddressOberstdorfallee3Lbl(): Text[100]
    begin
        exit(AddressOberstdorfallee3Lbl);
    end;

    procedure GetAddressOdenwaldweg19Lbl(): Text[100]
    begin
        exit(AddressOdenwaldweg19Lbl);
    end;

    procedure GetAddressOssenreyerstr5Lbl(): Text[100]
    begin
        exit(AddressOssenreyerstr5Lbl);
    end;

    procedure GetAddressPaderbornerweg303Lbl(): Text[100]
    begin
        exit(AddressPaderbornerweg303Lbl);
    end;

    procedure GetAddressPaulstrae123Lbl(): Text[100]
    begin
        exit(AddressPaulstrae123Lbl);
    end;

    procedure GetAddressPoststrae123Lbl(): Text[100]
    begin
        exit(AddressPoststrae123Lbl);
    end;

    procedure GetAddressPotsdamerstrasse1Lbl(): Text[100]
    begin
        exit(AddressPotsdamerstrasse1Lbl);
    end;

    procedure GetAddressPrenzlauerAllee9Tok(): Text[100]
    begin
        exit(AddressPrenzlauerAllee9Tok);
    end;

    procedure GetAddressRathausallee555Lbl(): Text[100]
    begin
        exit(AddressRathausallee555Lbl);
    end;

    procedure GetAddressReichenbachstrasse789Lbl(): Text[100]
    begin
        exit(AddressReichenbachstrasse789Lbl);
    end;

    procedure GetAddressRgenstrasse99Lbl(): Text[100]
    begin
        exit(AddressRgenstrasse99Lbl);
    end;

    procedure GetAddressRheinlandweg46Lbl(): Text[100]
    begin
        exit(AddressRheinlandweg46Lbl);
    end;

    procedure GetAddressRhinelandplatz124Lbl(): Text[100]
    begin
        exit(AddressRhinelandplatz124Lbl);
    end;

    procedure GetAddressRhinestrasse101Lbl(): Text[100]
    begin
        exit(AddressRhinestrasse101Lbl);
    end;

    procedure GetAddressRingstrae54Lbl(): Text[100]
    begin
        exit(AddressRingstrae54Lbl);
    end;

    procedure GetAddressRmerstrasse123Lbl(): Text[100]
    begin
        exit(AddressRmerstrasse123Lbl);
    end;

    procedure GetAddressRobertKochStrae678Lbl(): Text[100]
    begin
        exit(AddressRobertKochStrae678Lbl);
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

    procedure GetAddressRostockerplatz58Lbl(): Text[100]
    begin
        exit(AddressRostockerplatz58Lbl);
    end;

    procedure GetAddressSaalestrasse4Lbl(): Text[100]
    begin
        exit(AddressSaalestrasse4Lbl);
    end;

    procedure GetAddressSaarbrckenweg123Lbl(): Text[100]
    begin
        exit(AddressSaarbrckenweg123Lbl);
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

    procedure GetAddressSchillerplatz84Lbl(): Text[100]
    begin
        exit(AddressSchillerplatz84Lbl);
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

    procedure GetAddressSchlossallee987Lbl(): Text[100]
    begin
        exit(AddressSchlossallee987Lbl);
    end;

    procedure GetAddressSchlossplatz14Tok(): Text[100]
    begin
        exit(AddressSchlossplatz14Tok);
    end;

    procedure GetAddressSchlossplatz22Tok(): Text[100]
    begin
        exit(AddressSchlossplatz22Tok);
    end;

    procedure GetAddressSchlossplatz789Lbl(): Text[100]
    begin
        exit(AddressSchlossplatz789Lbl);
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

    procedure GetAddressSchuhstr77Lbl(): Text[100]
    begin
        exit(AddressSchuhstr77Lbl);
    end;

    procedure GetAddressSchumannstrae6Lbl(): Text[100]
    begin
        exit(AddressSchumannstrae6Lbl);
    end;

    procedure GetAddressSchwarzwaldallee763Lbl(): Text[100]
    begin
        exit(AddressSchwarzwaldallee763Lbl);
    end;

    procedure GetAddressSchwarzwaldweg789Lbl(): Text[100]
    begin
        exit(AddressSchwarzwaldweg789Lbl);
    end;

    procedure GetAddressSchwerinerweg50Lbl(): Text[100]
    begin
        exit(AddressSchwerinerweg50Lbl);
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

    procedure GetAddressSpeyerplatz4bLbl(): Text[100]
    begin
        exit(AddressSpeyerplatz4bLbl);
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

    procedure GetAddressStrget101bLbl(): Text[100]
    begin
        exit(AddressStrget101bLbl);
    end;

    procedure GetAddressTalstrae3Lbl(): Text[100]
    begin
        exit(AddressTalstrae3Lbl);
    end;

    procedure GetAddressTalstrae4Lbl(): Text[100]
    begin
        exit(AddressTalstrae4Lbl);
    end;

    procedure GetAddressTeutoburgerstrasse5Lbl(): Text[100]
    begin
        exit(AddressTeutoburgerstrasse5Lbl);
    end;

    procedure GetAddressTextilweg8Lbl(): Text[100]
    begin
        exit(AddressTextilweg8Lbl);
    end;

    procedure GetAddressThringenweg789Lbl(): Text[100]
    begin
        exit(AddressThringenweg789Lbl);
    end;

    procedure GetAddressTiergartenstrasse12Tok(): Text[100]
    begin
        exit(AddressTiergartenstrasse12Tok);
    end;

    procedure GetAddressTrierweg78Lbl(): Text[100]
    begin
        exit(AddressTrierweg78Lbl);
    end;

    procedure GetAddressVeitscherstr5Lbl(): Text[100]
    begin
        exit(AddressVeitscherstr5Lbl);
    end;

    procedure GetAddressVogatsikouStr8Lbl(): Text[100]
    begin
        exit(AddressVogatsikouStr8Lbl);
    end;

    procedure GetAddressWagnerplatz456Lbl(): Text[100]
    begin
        exit(AddressWagnerplatz456Lbl);
    end;

    procedure GetAddressWaldweg35Lbl(): Text[100]
    begin
        exit(AddressWaldweg35Lbl);
    end;

    procedure GetAddressWarschauerStrasse33Tok(): Text[100]
    begin
        exit(AddressWarschauerStrasse33Tok);
    end;

    procedure GetAddressWeimarweg56Lbl(): Text[100]
    begin
        exit(AddressWeimarweg56Lbl);
    end;

    procedure GetAddressWeselplatz2Lbl(): Text[100]
    begin
        exit(AddressWeselplatz2Lbl);
    end;

    procedure GetAddressWeserstrasse5Lbl(): Text[100]
    begin
        exit(AddressWeserstrasse5Lbl);
    end;

    procedure GetAddressWesternstr120Lbl(): Text[100]
    begin
        exit(AddressWesternstr120Lbl);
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

    procedure GetAddressWiesbadenerstrasse12Lbl(): Text[100]
    begin
        exit(AddressWiesbadenerstrasse12Lbl);
    end;

    procedure GetAddressWilmersdorferStrasse14Tok(): Text[100]
    begin
        exit(AddressWilmersdorferStrasse14Tok);
    end;

    procedure GetAddressWrzburgerstrasse15Lbl(): Text[100]
    begin
        exit(AddressWrzburgerstrasse15Lbl);
    end;

    procedure GetAddressWuppertalerplatz505Lbl(): Text[100]
    begin
        exit(AddressWuppertalerplatz505Lbl);
    end;

    procedure GetAugustBebelStr201Lbl(): Text[100]
    begin
        exit(AugustBebelStr201Lbl);
    end;

    procedure GetBornaerStrTok(): Text[100]
    begin
        exit(BornaerStrTok);
    end;

    procedure GetCityStralsundLbl(): Text[30]
    begin
        exit(CityStralsundLbl);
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

    procedure GetAddress2RheinGalerieLbl(): Text[50]
    begin
        exit(Address2RheinGalerieLbl);
    end;
    // Getter

    procedure GetAddress2SamsungDongKangLbl(): Text[50]
    begin
        exit(Address2SamsungDongKangLbl);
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

    procedure GetAddressBahnhofLane4Lbl(): Text[100]
    begin
        exit(AddressBahnhofLane4Lbl);
    end;

    procedure GetAddressBayernring555Lbl(): Text[100]
    begin
        exit(AddressBayernring555Lbl);
    end;

    procedure GetAddressBcsiu250Lbl(): Text[100]
    begin
        exit(AddressBcsiu250Lbl);
    end;

    procedure GetAddressBLbl(): Text[100]
    begin
        exit(AddressBLbl);
    end;

    procedure GetAddressBodenseepromenade5Lbl(): Text[100]
    begin
        exit(AddressBodenseepromenade5Lbl);
    end;

    procedure GetAddressCivicCenterTok(): Text[100]
    begin
        exit(AddressCivicCenterTok);
    end;

    procedure GetAddressDobongGuTok(): Text[100]
    begin
        exit(AddressDobongGuTok);
    end;

    procedure GetAddressElbepromenade246Lbl(): Text[100]
    begin
        exit(AddressElbepromenade246Lbl);
    end;

    procedure GetAddressElsassring8Lbl(): Text[100]
    begin
        exit(AddressElsassring8Lbl);
    end;

    procedure GetAddressFischerring5Lbl(): Text[100]
    begin
        exit(AddressFischerring5Lbl);
    end;

    procedure GetAddressFlensburgerring66Lbl(): Text[100]
    begin
        exit(AddressFlensburgerring66Lbl);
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

    procedure GetAddressHarzring7Lbl(): Text[100]
    begin
        exit(AddressHarzring7Lbl);
    end;

    procedure GetAddressHauptbahnhof1Lbl(): Text[100]
    begin
        exit(AddressHauptbahnhof1Lbl);
    end;

    procedure GetAddressHeegbarg17Lbl(): Text[100]
    begin
        exit(AddressHeegbarg17Lbl);
    end;

    procedure GetAddressHolm76Lbl(): Text[100]
    begin
        exit(AddressHolm76Lbl);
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

    procedure GetAddressKupferhof90Lbl(): Text[100]
    begin
        exit(AddressKupferhof90Lbl);
    end;

    procedure GetAddressKurfrstendamm111Lbl(): Text[100]
    begin
        exit(AddressKurfrstendamm111Lbl);
    end;

    procedure GetAddressKurfuerstendamm22Tok(): Text[100]
    begin
        exit(AddressKurfuerstendamm22Tok);
    end;

    procedure GetAddressLbeckerring6Lbl(): Text[100]
    begin
        exit(AddressLbeckerring6Lbl);
    end;

    procedure GetAddressMarkt5Lbl(): Text[100]
    begin
        exit(AddressMarkt5Lbl);
    end;

    procedure GetAddressMuehlenkamp48Lbl(): Text[100]
    begin
        exit(AddressMuehlenkamp48Lbl);
    end;

    procedure GetAddressNeumarkt113Lbl(): Text[100]
    begin
        exit(AddressNeumarkt113Lbl);
    end;

    procedure GetAddressNeuschwansteinring23Lbl(): Text[100]
    begin
        exit(AddressNeuschwansteinring23Lbl);
    end;

    procedure GetAddressNeuschwansteinring7Lbl(): Text[100]
    begin
        exit(AddressNeuschwansteinring7Lbl);
    end;

    procedure GetAddressNieuwestad93Lbl(): Text[100]
    begin
        exit(AddressNieuwestad93Lbl);
    end;

    procedure GetAddressNikolaiort56Lbl(): Text[100]
    begin
        exit(AddressNikolaiort56Lbl);
    end;

    procedure GetAddressOsdorferLane2Lbl(): Text[100]
    begin
        exit(AddressOsdorferLane2Lbl);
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

    procedure GetAddressSchleswigHolsteinring55Lbl(): Text[100]
    begin
        exit(AddressSchleswigHolsteinring55Lbl);
    end;

    procedure GetAddresssFashionHouseLbl(): Text[100]
    begin
        exit(AddresssFashionHouseLbl);
    end;

    procedure GetAddressSilkevej44Lbl(): Text[100]
    begin
        exit(AddressSilkevej44Lbl);
    end;

    procedure GetAddresssLbl(): Text[100]
    begin
        exit(AddresssLbl);
    end;

    procedure GetAddressSophienblatt3Lbl(): Text[100]
    begin
        exit(AddressSophienblatt3Lbl);
    end;

    procedure GetAddresssStyleHubGmbHLbl(): Text[100]
    begin
        exit(AddresssStyleHubGmbHLbl);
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

    procedure GetCityAbtenauLbl(): Text[30]
    begin
        exit(CityAbtenauLbl);
    end;

    procedure GetCityAlmeloLbl(): Text[30]
    begin
        exit(CityAlmeloLbl);
    end;

    procedure GetCityAnkhMorporkLbl(): Text[30]
    begin
        exit(CityAnkhMorporkLbl);
    end;

    procedure GetCityAschaffenburgLbl(): Text[30]
    begin
        exit(CityAschaffenburgLbl);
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

    procedure GetCityBadHomburgLbl(): Text[30]
    begin
        exit(CityBadHomburgLbl);
    end;

    procedure GetCityBeijingLbl(): Text[30]
    begin
        exit(CityBeijingLbl);
    end;

    procedure GetCityBergischGladbachLbl(): Text[30]
    begin
        exit(CityBergischGladbachLbl);
    end;

    procedure GetCityBielefeldLbl(): Text[30]
    begin
        exit(CityBielefeldLbl);
    end;

    procedure GetCityBocholtLbl(): Text[30]
    begin
        exit(CityBocholtLbl);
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

    procedure GetCityBraunschweigLbl(): Text[30]
    begin
        exit(CityBraunschweigLbl);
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

    procedure GetCityDahlwitzHoppegartenLbl(): Text[30]
    begin
        exit(CityDahlwitzHoppegartenLbl);
    end;

    procedure GetCityDarscheidLbl(): Text[30]
    begin
        exit(CityDarscheidLbl);
    end;

    procedure GetCityDessauLbl(): Text[30]
    begin
        exit(CityDessauLbl);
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

    procedure GetCityDrenLbl(): Text[30]
    begin
        exit(CityDrenLbl);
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

    procedure GetCityErlangenLbl(): Text[30]
    begin
        exit(CityErlangenLbl);
    end;

    procedure GetCityEsbjergLbl(): Text[30]
    begin
        exit(CityEsbjergLbl);
    end;

    procedure GetCityEschweilerLbl(): Text[30]
    begin
        exit(CityEschweilerLbl);
    end;

    procedure GetCityEssenLbl(): Text[30]
    begin
        exit(CityEssenLbl);
    end;

    procedure GetCityFeldkirchenDonauLbl(): Text[30]
    begin
        exit(CityFeldkirchenDonauLbl);
    end;

    procedure GetCityFlensburgLbl(): Text[30]
    begin
        exit(CityFlensburgLbl);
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

    procedure GetCityGnthersdorfLbl(): Text[30]
    begin
        exit(CityGnthersdorfLbl);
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

    procedure GetCityHagenLbl(): Text[30]
    begin
        exit(CityHagenLbl);
    end;

    procedure GetCityHammLbl(): Text[30]
    begin
        exit(CityHammLbl);
    end;

    procedure GetCityHanauLbl(): Text[30]
    begin
        exit(CityHanauLbl);
    end;

    procedure GetCityHannoverLbl(): Text[30]
    begin
        exit(CityHannoverLbl);
    end;

    procedure GetCityHildenLbl(): Text[30]
    begin
        exit(CityHildenLbl);
    end;

    procedure GetCityHomburgLbl(): Text[30]
    begin
        exit(CityHomburgLbl);
    end;

    procedure GetCityHrthLbl(): Text[30]
    begin
        exit(CityHrthLbl);
    end;

    procedure GetCityHunenbergLbl(): Text[30]
    begin
        exit(CityHunenbergLbl);
    end;

    procedure GetCityInnsbruckLbl(): Text[30]
    begin
        exit(CityInnsbruckLbl);
    end;

    procedure GetCityKainischLbl(): Text[30]
    begin
        exit(CityKainischLbl);
    end;

    procedure GetCityKaiserslauternLbl(): Text[30]
    begin
        exit(CityKaiserslauternLbl);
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

    procedure GetCityKasselLbl(): Text[30]
    begin
        exit(CityKasselLbl);
    end;

    procedure GetCityKbenhavnLbl(): Text[30]
    begin
        exit(CityKbenhavnLbl);
    end;

    procedure GetCityKenzingenLbl(): Text[30]
    begin
        exit(CityKenzingenLbl);
    end;

    procedure GetCityKielLbl(): Text[30]
    begin
        exit(CityKielLbl);
    end;

    procedure GetCityKlnLbl(): Text[30]
    begin
        exit(CityKlnLbl);
    end;

    procedure GetCityKoblenzLbl(): Text[30]
    begin
        exit(CityKoblenzLbl);
    end;

    procedure GetCityKocevjeLbl(): Text[30]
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

    procedure GetCityLangenLbl(): Text[30]
    begin
        exit(CityLangenLbl);
    end;

    procedure GetCityLbeckLbl(): Text[30]
    begin
        exit(CityLbeckLbl);
    end;

    procedure GetCityLeverkusenLbl(): Text[30]
    begin
        exit(CityLeverkusenLbl);
    end;

    procedure GetCityLichtenvoordeLbl(): Text[30]
    begin
        exit(CityLichtenvoordeLbl);
    end;

    procedure GetCityLiebertwolkwitzLbl(): Text[30]
    begin
        exit(CityLiebertwolkwitzLbl);
    end;

    procedure GetCityLinzLbl(): Text[30]
    begin
        exit(CityLinzLbl);
    end;

    procedure GetCityLneburgLbl(): Text[30]
    begin
        exit(CityLneburgLbl);
    end;

    procedure GetCityLnenLbl(): Text[30]
    begin
        exit(CityLnenLbl);
    end;

    procedure GetCityLondonW86NALbl(): Text[30]
    begin
        exit(CityLondonW86NALbl);
    end;

    procedure GetCityLudwigshafenLbl(): Text[30]
    begin
        exit(CityLudwigshafenLbl);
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

    procedure GetCityMainzLbl(): Text[30]
    begin
        exit(CityMainzLbl);
    end;

    procedure GetCityMannheimLbl(): Text[30]
    begin
        exit(CityMannheimLbl);
    end;

    procedure GetCityMhlheimLbl(): Text[30]
    begin
        exit(CityMhlheimLbl);
    end;

    procedure GetCityMitterdorfLbl(): Text[30]
    begin
        exit(CityMitterdorfLbl);
    end;

    procedure GetCityMnchengladbachLbl(): Text[30]
    begin
        exit(CityMnchengladbachLbl);
    end;

    procedure GetCityMnchenLbl(): Text[30]
    begin
        exit(CityMnchenLbl);
    end;

    procedure GetCityMnsterLbl(): Text[30]
    begin
        exit(CityMnsterLbl);
    end;

    procedure GetCityMontemurloPoLbl(): Text[30]
    begin
        exit(CityMontemurloPoLbl);
    end;

    procedure GetCityMuenchenLbl(): Text[30]
    begin
        exit(CityMuenchenLbl);
    end;

    procedure GetCityMuensterLbl(): Text[30]
    begin
        exit(CityMuensterLbl);
    end;

    procedure GetCityMusterortLbl(): Text[30]
    begin
        exit(CityMusterortLbl);
    end;

    procedure GetCityMusterstadtLbl(): Text[30]
    begin
        exit(CityMusterstadtLbl);
    end;

    procedure GetCityNeuDelhiLbl(): Text[30]
    begin
        exit(CityNeuDelhiLbl);
    end;

    procedure GetCityNeuIsenburgLbl(): Text[30]
    begin
        exit(CityNeuIsenburgLbl);
    end;

    procedure GetCityNeunkirchenLbl(): Text[30]
    begin
        exit(CityNeunkirchenLbl);
    end;

    procedure GetCityNeussLbl(): Text[30]
    begin
        exit(CityNeussLbl);
    end;

    procedure GetCityNeuWulmstorfLbl(): Text[30]
    begin
        exit(CityNeuWulmstorfLbl);
    end;

    procedure GetCityNorderstedtLbl(): Text[30]
    begin
        exit(CityNorderstedtLbl);
    end;

    procedure GetCityNrnbergLbl(): Text[30]
    begin
        exit(CityNrnbergLbl);
    end;

    procedure GetCityNum04289Lbl(): Text[30]
    begin
        exit(CityNum04289Lbl);
    end;

    procedure GetCityNum04299Lbl(): Text[30]
    begin
        exit(CityNum04299Lbl);
    end;

    procedure GetCityNussdorfLbl(): Text[30]
    begin
        exit(CityNussdorfLbl);
    end;

    procedure GetCityOberhausenLbl(): Text[30]
    begin
        exit(CityOberhausenLbl);
    end;

    procedure GetCityOeldeLbl(): Text[30]
    begin
        exit(CityOeldeLbl);
    end;

    procedure GetCityOffenburgLbl(): Text[30]
    begin
        exit(CityOffenburgLbl);
    end;

    procedure GetCityOsnabrckLbl(): Text[30]
    begin
        exit(CityOsnabrckLbl);
    end;

    procedure GetCityPaderbornLbl(): Text[30]
    begin
        exit(CityPaderbornLbl);
    end;

    procedure GetCityPilsenLbl(): Text[30]
    begin
        exit(CityPilsenLbl);
    end;

    procedure GetCityPotsdamLbl(): Text[30]
    begin
        exit(CityPotsdamLbl);
    end;

    procedure GetCityRahdenLbl(): Text[30]
    begin
        exit(CityRahdenLbl);
    end;

    procedure GetCityRecklinghausenLbl(): Text[30]
    begin
        exit(CityRecklinghausenLbl);
    end;

    procedure GetCityRegensburgLbl(): Text[30]
    begin
        exit(CityRegensburgLbl);
    end;

    procedure GetCityReinbekLbl(): Text[30]
    begin
        exit(CityReinbekLbl);
    end;

    procedure GetCityRoemhildLbl(): Text[30]
    begin
        exit(CityRoemhildLbl);
    end;

    procedure GetCityRosenheimLbl(): Text[30]
    begin
        exit(CityRosenheimLbl);
    end;

    procedure GetCityRostockLbl(): Text[30]
    begin
        exit(CityRostockLbl);
    end;

    procedure GetCitySaarbrckenLbl(): Text[30]
    begin
        exit(CitySaarbrckenLbl);
    end;

    procedure GetCitySaarlouisLbl(): Text[30]
    begin
        exit(CitySaarlouisLbl);
    end;

    procedure GetCitySalzburgLbl(): Text[30]
    begin
        exit(CitySalzburgLbl);
    end;

    // PostCode Label Procedures

    procedure GetCitySchenefeldHolsteinLbl(): Text[30]
    begin
        exit(CitySchenefeldHolsteinLbl);
    end;

    procedure GetCitySchweinfurtLbl(): Text[30]
    begin
        exit(CitySchweinfurtLbl);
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

    procedure GetCitySiegburgLbl(): Text[30]
    begin
        exit(CitySiegburgLbl);
    end;

    procedure GetCitySiegenLbl(): Text[30]
    begin
        exit(CitySiegenLbl);
    end;

    procedure GetCitySindelfingenLbl(): Text[30]
    begin
        exit(CitySindelfingenLbl);
    end;

    procedure GetCitySolingenLbl(): Text[30]
    begin
        exit(CitySolingenLbl);
    end;

    procedure GetCityStMoritzLbl(): Text[30]
    begin
        exit(CityStMoritzLbl);
    end;

    procedure GetCitySulzbachTaunusLbl(): Text[30]
    begin
        exit(CitySulzbachTaunusLbl);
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

    procedure GetCityTroisdorfLbl(): Text[30]
    begin
        exit(CityTroisdorfLbl);
    end;

    procedure GetCityTuttlingenLbl(): Text[30]
    begin
        exit(CityTuttlingenLbl);
    end;

    procedure GetCityUlmLbl(): Text[30]
    begin
        exit(CityUlmLbl);
    end;

    procedure GetCityUnnaLbl(): Text[30]
    begin
        exit(CityUnnaLbl);
    end;

    procedure GetCityUntergriesbachLbl(): Text[30]
    begin
        exit(CityUntergriesbachLbl);
    end;

    procedure GetCityViernheimLbl(): Text[30]
    begin
        exit(CityViernheimLbl);
    end;

    procedure GetCityWeiterstadtLbl(): Text[30]
    begin
        exit(CityWeiterstadtLbl);
    end;

    procedure GetCityWiesbadenLbl(): Text[30]
    begin
        exit(CityWiesbadenLbl);
    end;

    procedure GetCityWildauLbl(): Text[30]
    begin
        exit(CityWildauLbl);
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

    procedure GetCityWuppertalLbl(): Text[30]
    begin
        exit(CityWuppertalLbl);
    end;

    procedure GetCityZhejiangLbl(): Text[30]
    begin
        exit(CityZhejiangLbl);
    end;

    procedure GetCityZhuhaiLbl(): Text[30]
    begin
        exit(CityZhuhaiLbl);
    end;

    procedure GetCityZoetermeerLbl(): Text[30]
    begin
        exit(CityZoetermeerLbl);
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

    procedure GetNeumarktTok(): Text[100]
    begin
        exit(NeumarktTok);
    end;

    procedure GetPrinzipalmarktTok(): Text[100]
    begin
        exit(PrinzipalmarktTok);
    end;
}




