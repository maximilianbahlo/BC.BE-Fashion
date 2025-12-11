namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5240964 "Vendor No/Colour Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // VENDOR NUMBERS
        // ========================================
        VendorNo70001Tok: Label '70001', Locked = true;
        VendorNo70002Tok: Label '70002', Locked = true;
        VendorNo70003Tok: Label '70003', Locked = true;
        VendorNo70004Tok: Label '70004', Locked = true;
        VendorNo70005Tok: Label '70005', Locked = true;
        VendorNo70007Tok: Label '70007', Locked = true;
        VendorNo70008Tok: Label '70008', Locked = true;
        VendorNo70009Tok: Label '70009', Locked = true;
        VendorNo70010Tok: Label '70010', Locked = true;
        VendorNo70011Tok: Label '70011', Locked = true;
        VendorNo70012Tok: Label '70012', Locked = true;
        VendorNo70013Tok: Label '70013', Locked = true;
        VendorNo70014Tok: Label '70014', Locked = true;
        VendorNo70015Tok: Label '70015', Locked = true;
        VendorNo70016Tok: Label '70016', Locked = true;
        VendorNo70017Tok: Label '70017', Locked = true;
        VendorNo70018Tok: Label '70018', Locked = true;
        VendorNo70019Tok: Label '70019', Locked = true;
        VendorNo70020Tok: Label '70020', Locked = true;
        VendorNo70021Tok: Label '70021', Locked = true;
        VendorNo70022Tok: Label '70022', Locked = true;
        VendorNo70023Tok: Label '70023', Locked = true;
        VendorNo70024Tok: Label '70024', Locked = true;
        VendorNo70025Tok: Label '70025', Locked = true;
        VendorNo70026Tok: Label '70026', Locked = true;
        VendorNo70027Tok: Label '70027', Locked = true;
        VendorNo70028Tok: Label '70028', Locked = true;
        VendorNo70029Tok: Label '70029', Locked = true;
        VendorNo70030Tok: Label '70030', Locked = true;
        VendorNo70031Tok: Label '70031', Locked = true;
        VendorNo70032Tok: Label '70032', Locked = true;
        VendorNo70033Tok: Label '70033', Locked = true;
        VendorNo70034Tok: Label '70034', Locked = true;
        VendorNo70035Tok: Label '70035', Locked = true;
        VendorNo70036Tok: Label '70036', Locked = true;
        VendorNo70048Tok: Label '70048', Locked = true;
        VendorNo70049Tok: Label '70049', Locked = true;
        VendorNo70069Tok: Label '70069', Locked = true;
        VendorNo70074Tok: Label '70074', Locked = true;
        VendorNo70075Tok: Label '70075', Locked = true;
        VendorNo70076Tok: Label '70076', Locked = true;
        VendorNo70077Tok: Label '70077', Locked = true;
        VendorNo70078Tok: Label '70078', Locked = true;
        VendorNo70079Tok: Label '70079', Locked = true;
        VendorNo70080Tok: Label '70080', Locked = true;
        VendorNo70081Tok: Label '70081', Locked = true;
        VendorNo70082Tok: Label '70082', Locked = true;
        VendorNo70083Tok: Label '70083', Locked = true;
        VendorNo70084Tok: Label '70084', Locked = true;
        VendorNo70085Tok: Label '70085', Locked = true;
        VendorNo70086Tok: Label '70086', Locked = true;
        VendorNo70087Tok: Label '70087', Locked = true;
        VendorNo70088Tok: Label '70088', Locked = true;
        VendorNo70089Tok: Label '70089', Locked = true;
        VendorNo70090Tok: Label '70090', Locked = true;
        VendorNo70100Tok: Label '70100', Locked = true;
        VendorNo70102Tok: Label '70102', Locked = true;
        VendorNo70200Tok: Label '70200', Locked = true;
        VendorNo70300Tok: Label '70300', Locked = true;
        VendorNo70301Tok: Label '70301', Locked = true;
        VendorNo70302Tok: Label '70302', Locked = true;
        VendorNo70303Tok: Label '70303', Locked = true;
        VendorNo70304Tok: Label '70304', Locked = true;
        VendorNo70305Tok: Label '70305', Locked = true;
        VendorNo70308Tok: Label '70308', Locked = true;
        VendorNo70309Tok: Label '70309', Locked = true;
        VendorNo70310Tok: Label '70310', Locked = true;
        VendorNo70311Tok: Label '70311', Locked = true;
        VendorNo70312Tok: Label '70312', Locked = true;
        VendorNo70313Tok: Label '70313', Locked = true;
        VendorNo70314Tok: Label '70314', Locked = true;
        VendorNo70315Tok: Label '70315', Locked = true;
        VendorNo70318Tok: Label '70318', Locked = true;
        VendorNo71000Tok: Label '71000', Locked = true;
        VendorNo71001Tok: Label '71001', Locked = true;
        VendorNo71002Tok: Label '71002', Locked = true;
        VendorNo71003Tok: Label '71003', Locked = true;
        VendorNo71004Tok: Label '71004', Locked = true;
        VendorNo71005Tok: Label '71005', Locked = true;
        VendorNo71006Tok: Label '71006', Locked = true;
        VendorNo71007Tok: Label '71007', Locked = true;
        VendorNo71008Tok: Label '71008', Locked = true;
        VendorNo71009Tok: Label '71009', Locked = true;
        VendorNo80300Tok: Label '80300', Locked = true;
        VendorNo80400Tok: Label '80400', Locked = true;
        VendorNo80553Tok: Label '80553', Locked = true;
        VendorNo80663Tok: Label '80663', Locked = true;
        VendorNo80679Tok: Label '80679', Locked = true;
        VendorNo80717Tok: Label '80717', Locked = true;
        VendorNo80771Tok: Label '80771', Locked = true;
        VendorNo80814Tok: Label '80814', Locked = true;
        VendorNo81049Tok: Label '81049', Locked = true;
        VendorNo81116Tok: Label '81116', Locked = true;
        VendorNo81142Tok: Label '81142', Locked = true;
        VendorNo81174Tok: Label '81174', Locked = true;
        VendorNo81211Tok: Label '81211', Locked = true;
        VendorNo81253Tok: Label '81253', Locked = true;
        VendorNo81267Tok: Label '81267', Locked = true;
        VendorNo81275Tok: Label '81275', Locked = true;
        VendorNo81288Tok: Label '81288', Locked = true;
        VendorNo81301Tok: Label '81301', Locked = true;
        VendorNo81307Tok: Label '81307', Locked = true;
        VendorNo81313Tok: Label '81313', Locked = true;
        VendorNo81319Tok: Label '81319', Locked = true;
        VendorNo81328Tok: Label '81328', Locked = true;
        VendorNo81332Tok: Label '81332', Locked = true;
        VendorNo81335Tok: Label '81335', Locked = true;
        VendorNo90000Tok: Label '90000', Locked = true;
        VendorNoICFNAGTok: Label 'IC_FN_AG', Locked = true;
        VendorNoICFNGMBHTok: Label 'IC_FN_GMBH', Locked = true;
        VendorNoK00030Tok: Label 'K00030', Locked = true;
        VendorNoK00040Tok: Label 'K00040', Locked = true;
        VendorNoK00050Tok: Label 'K00050', Locked = true;
        VendorNoK00060Tok: Label 'K00060', Locked = true;
        VendorNoK00070Tok: Label 'K00070', Locked = true;
        VendorNoK00080Tok: Label 'K00080', Locked = true;
        VendorNoK00100Tok: Label 'K00100', Locked = true;
        VendorNoK00110Tok: Label 'K00110', Locked = true;

        // ========================================
        // VENDOR COLOUR CODES
        // ========================================
        VendorColour000Tok: Label '000', Locked = true;
        VendorColour001Tok: Label '001', Locked = true;
        VendorColour002Tok: Label '002', Locked = true;
        VendorColour003Tok: Label '003', Locked = true;
        VendorColour004Tok: Label '004', Locked = true;
        VendorColour005Tok: Label '005', Locked = true;
        VendorColour009Tok: Label '009', Locked = true;
        VendorColour010Tok: Label '010', Locked = true;
        VendorColour10Tok: Label '10', Locked = true;
        VendorColour012Tok: Label '012', Locked = true;
        VendorColour014Tok: Label '014', Locked = true;
        VendorColour017Tok: Label '017', Locked = true;
        VendorColour018Tok: Label '018', Locked = true;
        VendorColour021Tok: Label '021', Locked = true;
        VendorColour026Tok: Label '026', Locked = true;
        VendorColour030Tok: Label '030', Locked = true;
        VendorColour039Tok: Label '039', Locked = true;
        VendorColour0815_6Tok: Label '0815-6', Locked = true;
        VendorColour0920Tok: Label '0920', Locked = true;
        VendorColour099Tok: Label '099', Locked = true;
        VendorColour221Tok: Label '221', Locked = true;
        VendorColour222Tok: Label '222', Locked = true;
        VendorColour251Tok: Label '251', Locked = true;
        VendorColour302Tok: Label '302', Locked = true;
        VendorColour342Tok: Label '342', Locked = true;
        VendorColour346Tok: Label '346', Locked = true;
        VendorColour397Tok: Label '397', Locked = true;
        VendorColour4711Tok: Label '4711', Locked = true;
        VendorColour6221Tok: Label '6221', Locked = true;
        VendorColour640Tok: Label '640', Locked = true;
        VendorColour6905Tok: Label '6905', Locked = true;
        VendorColour70001_BLTok: Label '70001-BL', Locked = true;
        VendorColour70001_GETok: Label '70001-GE', Locked = true;
        VendorColour70001_GE_HETok: Label '70001-GE-HE', Locked = true;
        VendorColour70001_WSTok: Label '70001-WS', Locked = true;
        VendorColour70001Tok: Label '70001', Locked = true;
        VendorColour70014_0001Tok: Label '70014-0001', Locked = true;
        VendorColour70014_0002Tok: Label '70014_0002', Locked = true;
        VendorColour70014_0003Tok: Label '70014_0003', Locked = true;
        VendorColour70014_0004Tok: Label '70014_0004', Locked = true;
        VendorColour70014_0005Tok: Label '70014_0005', Locked = true;
        VendorColour702Tok: Label '702', Locked = true;
        VendorColour703Tok: Label '703', Locked = true;
        VendorColour72Tok: Label '72', Locked = true;
        VendorColour740Tok: Label '740', Locked = true;
        VendorColour744Tok: Label '744', Locked = true;
        VendorColour747Tok: Label '747', Locked = true;
        VendorColour750Tok: Label '750', Locked = true;
        VendorColour768Tok: Label '768', Locked = true;
        VendorColour901Tok: Label '901', Locked = true;
        VendorColour908Tok: Label '908', Locked = true;
        VendorColour919Tok: Label '919', Locked = true;
        VendorColour920Tok: Label '920', Locked = true;
        VendorColour927Tok: Label '927', Locked = true;
        VendorColour991Tok: Label '991', Locked = true;
        VendorColour997Tok: Label '997', Locked = true;
        VendorColour998Tok: Label '998', Locked = true;
        VendorColourBL_DUNKELTok: Label 'BL-DUNKEL', Locked = true;
        VendorColourGE_NormalLbl: Label 'GE-Normal';
        VendorColourK123Tok: Label 'K-123', Locked = true;
        VendorColourK1254Tok: Label 'K-1254', Locked = true;
        VendorColourK23567Tok: Label 'K-23567', Locked = true;
        VendorColourK2547Tok: Label 'K-2547', Locked = true;
        VendorColourK4444Tok: Label 'K-4444', Locked = true;
        VendorColourK5621Tok: Label 'K-5621', Locked = true;
        VendorColourK6135Tok: Label 'K-6135', Locked = true;
        VendorColourK8147Tok: Label 'K-8147', Locked = true;
        VendorColourK9757Tok: Label 'K-9757', Locked = true;
        VendorColourNEW_SILVERTok: Label 'NEW SILVER', Locked = true;
        VendorColourROSATok: Label 'ROSA', Locked = true;
        VendorColourT99GGTok: Label 'T99GG', Locked = true;
        VendorColourTest3Lbl: Label 'Test3';
        VendorColourTEST5Tok: Label 'TEST5', Locked = true;
        VendorColourTEST6Tok: Label 'TEST6', Locked = true;
        VendorColourWS_HellLbl: Label 'WS-Hell';
        VendorColourX46Tok: Label 'X46', Locked = true;
        VendorColourX49Tok: Label 'X49', Locked = true;

        // ========================================
        // VENDOR ITEM NUMBERS
        // ========================================
        VendorItem01234567Tok: Label 'VendorItem01234567';
        VendorItem016546512Tok: Label 'VendorItem016546512';
        VendorItem040503Tok: Label 'VendorItem040503';
        VendorItem050901Tok: Label 'VendorItem050901';
        VendorItem0509012Tok: Label 'VendorItem0509012';
        VendorItem060822Tok: Label 'VendorItem060822';
        VendorItem07890797Tok: Label 'VendorItem07890797';
        VendorItem080410Tok: Label 'VendorItem080410';
        VendorItem080729Tok: Label 'VendorItem080729';
        VendorItem080919Tok: Label 'VendorItem080919';
        VendorItem0815Tok: Label 'VendorItem0815';
        VendorItem08154711Tok: Label 'VendorItem08154711';
        VendorItem0815123Tok: Label 'VendorItem0815123';
        VendorItem0815SUMMERCHICTok: Label 'VendorItem0815SUMMERCHIC';
        VendorItem0879Tok: Label 'VendorItem0879';
        VendorItem0916WINTERCHICTok: Label 'VendorItem0916WINTERCHIC';
        VendorItem0945988Tok: Label 'VendorItem0945988';
        VendorItem1020099Tok: Label 'VendorItem1020099';
        VendorItem1040224Tok: Label 'VendorItem1040224';
        VendorItem10467Tok: Label 'VendorItem10467';
        VendorItem10547Tok: Label 'VendorItem10547';
        VendorItem10985Tok: Label 'VendorItem10985';
        VendorItem101000911Tok: Label 'VendorItem101000911';
        VendorItem1100308Tok: Label 'VendorItem1100308';
        VendorItem110155Tok: Label 'VendorItem110155';
        VendorItem110230Tok: Label 'VendorItem110230';
        VendorItem1111Tok: Label 'VendorItem1111';
        VendorItem1130002Tok: Label 'VendorItem1130002';
        VendorItem1130007Tok: Label 'VendorItem1130007';
        VendorItem114455Tok: Label 'VendorItem114455';
        VendorItem12345Tok: Label 'VendorItem12345';
        VendorItem123456Tok: Label 'VendorItem123456';
        VendorItem123456789Tok: Label 'VendorItem123456789';

#pragma warning disable AA0240
        VendorItem123456988965Tok: Label 'VendorItem123456988965';
        VendorItem123569879663Tok: Label 'VendorItem123569879663';
        VendorItem12345679869887Tok: Label 'VendorItem12345679869887';
#pragma warning restore AA0240
        VendorItem12347789ITok: Label 'VendorItem12347789I';
        VendorItem1234555Tok: Label 'VendorItem1234555';
        VendorItem12475Tok: Label 'VendorItem12475';
        VendorItem1605889Tok: Label 'VendorItem1605889';
        VendorItem1850Tok: Label 'VendorItem1850';
        VendorItem1901500Tok: Label 'VendorItem1901500';
        VendorItem20100419Tok: Label 'VendorItem20100419';
        VendorItem20120111Tok: Label 'VendorItem20120111';
        VendorItem2012113001Tok: Label 'VendorItem2012113001';
        VendorItem2012121201Tok: Label 'VendorItem2012121201';
        VendorItem201211281Tok: Label 'VendorItem201211281';
        VendorItem201211282Tok: Label 'VendorItem201211282';
        VendorItem201211283Tok: Label 'VendorItem201211283';
        VendorItem201211284Tok: Label 'VendorItem201211284';
        VendorItem201211291Tok: Label 'VendorItem201211291';
        VendorItem2013051301Tok: Label 'VendorItem2013051301';
#pragma warning disable AA0240
        VendorItem20130527001Tok: Label 'VendorItem20130527001';
        VendorItem201306200001Tok: Label 'VendorItem201306200001';
#pragma warning restore AA0240

        VendorItem2013110901Tok: Label 'VendorItem2013110901';
        VendorItem201350601Tok: Label 'VendorItem201350601';
        VendorItem2014062501Tok: Label 'VendorItem2014062501';
        VendorItem2014070701Tok: Label 'VendorItem2014070701';
        VendorItem2014073001Tok: Label 'VendorItem2014073001';
        VendorItem2015071701Tok: Label 'VendorItem2015071701';
        VendorItem2015093003Tok: Label 'VendorItem2015093003';
        VendorItem2015093004Tok: Label 'VendorItem2015093004';
        VendorItem2015093005Tok: Label 'VendorItem2015093005';
#pragma warning disable AA0240
        VendorItem20150930003Tok: Label 'VendorItem20150930003';
#pragma warning restore AA0240
        VendorItem20160704Tok: Label 'VendorItem20160704';
        VendorItem2059Tok: Label 'VendorItem2059';
        VendorItem21841BUFFALOTok: Label 'VendorItem21841BUFFALO';
        VendorItem2220000Tok: Label 'VendorItem2220000';
        VendorItem22231Tok: Label 'VendorItem22231';
        VendorItem228Tok: Label 'VendorItem228';
        VendorItem25022016Tok: Label 'VendorItem25022016';
        VendorItem25074Tok: Label 'VendorItem25074';
        VendorItem2975Tok: Label 'VendorItem2975';
        VendorItem32023Tok: Label 'VendorItem32023';
        VendorItem32023ATok: Label 'VendorItem32023A';
        VendorItem3239045Tok: Label 'VendorItem3239045';
        VendorItem343906Tok: Label 'VendorItem343906';
        VendorItem37183137Tok: Label 'VendorItem37183137';
        VendorItem38292001Tok: Label 'VendorItem38292001';
        VendorItem3874Tok: Label 'VendorItem3874';
        VendorItem447788LL99LTok: Label 'VendorItem447788LL99L';
        VendorItem452123Tok: Label 'VendorItem452123';
        VendorItem4584234Tok: Label 'VendorItem4584234';
        VendorItem4605Tok: Label 'VendorItem4605';
        VendorItem470975Tok: Label 'VendorItem470975';
        VendorItem4938Tok: Label 'VendorItem4938';
        VendorItem5166211Tok: Label 'VendorItem5166211';
        VendorItem51553903Tok: Label 'VendorItem51553903';
        VendorItem5155390367Tok: Label 'VendorItem5155390367';
        VendorItem54023Tok: Label 'VendorItem54023';
        VendorItem5694301Tok: Label 'VendorItem5694301';
        VendorItem585684Tok: Label 'VendorItem585684';
        VendorItem5809850Tok: Label 'VendorItem5809850';
        VendorItem5844Tok: Label 'VendorItem5844';
        VendorItem5846Tok: Label 'VendorItem5846';
        VendorItem603SEIDETok: Label 'VendorItem603SEIDE';
        VendorItem6000Tok: Label 'VendorItem6000';
        VendorItem609064Tok: Label 'VendorItem609064';
        VendorItem609065Tok: Label 'VendorItem609065';
        VendorItem64015Tok: Label 'VendorItem64015';
        VendorItem67130Tok: Label 'VendorItem67130';
        VendorItem72504Tok: Label 'VendorItem72504';
        VendorItem728Tok: Label 'VendorItem728';
        VendorItem752Tok: Label 'VendorItem752';
        VendorItem765345Tok: Label 'VendorItem765345';
        VendorItem7799666Tok: Label 'VendorItem7799666';
        VendorItem812Tok: Label 'VendorItem812';
        VendorItem85114Tok: Label 'VendorItem85114';
        VendorItem863Tok: Label 'VendorItem863';
        VendorItem867313Tok: Label 'VendorItem867313';
        VendorItem87977657Tok: Label 'VendorItem87977657';
        VendorItem89045Tok: Label 'VendorItem89045';
        VendorItem90501Tok: Label 'VendorItem90501';
        VendorItem9430968Tok: Label 'VendorItem9430968';
        VendorItem918840Tok: Label 'VendorItem918840';
        VendorItem91834Tok: Label 'VendorItem91834';
        VendorItem945678Tok: Label 'VendorItem945678';
        VendorItemALFTok: Label 'VendorItemALF';
        VendorItemB507Tok: Label 'VendorItemB507';
        VendorItemBrittaTok: Label 'VendorItemBritta';
        VendorItemCB101Tok: Label 'VendorItemCB101';
        VendorItemCloth123456Tok: Label 'VendorItemCloth123456';
        VendorItemDDDDTok: Label 'VendorItemDDDD';
        VendorItemFSBBGRJTok: Label 'VendorItemFSBBGRJ';
        VendorItemG813Tok: Label 'VendorItemG813';
        VendorItemGeorgWilhelmTok: Label 'VendorItemGeorgWilhelm';
        VendorItemHJ0100200Tok: Label 'VendorItemHJ0100200';
        VendorItemJosefineTok: Label 'VendorItemJosefine';
        VendorItemKN105Tok: Label 'VendorItemKN105';
        VendorItemM1801L502Tok: Label 'VendorItemM1801L502';
        VendorItemMAXIMTok: Label 'VendorItemMAXIM';
        VendorItemProduct425baTok: Label 'VendorItemProduct425ba';
        VendorItemProduct425DTok: Label 'VendorItemProduct425D';
        VendorItemProduct501LnTok: Label 'VendorItemProduct501Ln';
#pragma warning disable AA0240
        VendorItemPU764217842187Tok: Label 'VendorItemPU764217842187';
#pragma warning restore AA0240
        VendorItemQWRADVTok: Label 'VendorItemQWRADV';
        VendorItemS2547Tok: Label 'VendorItemS2547';
        VendorItemS36547Tok: Label 'VendorItemS36547';
        VendorItemS56473Tok: Label 'VendorItemS56473';
        VendorItemSH001234Tok: Label 'VendorItemSH001234';
        VendorItemTESTMTH123Tok: Label 'VendorItemTESTMTH123';
        VendorItemTESTMTH234Tok: Label 'VendorItemTESTMTH234';
        VendorItemTESTMTH345Tok: Label 'VendorItemTESTMTH345';
        VendorItemTEST99Tok: Label 'VendorItemTEST99';
        VendorItemTESTTHKTok: Label 'VendorItemTESTTHK';
        VendorItemTFD1507311Tok: Label 'VendorItemTFD1507311';
        VendorItemTFD160129P1Tok: Label 'VendorItemTFD160129P1';
        VendorItemTinaTok: Label 'VendorItemTina';
        VendorItemTrJaTegernseeTok: Label 'VendorItemTrJaTegernsee';
        VendorItemTWITCHTok: Label 'VendorItemTWITCH';

        // ========================================
        // SPECIAL LABELS
        // ========================================
        AlinaLbl: Label 'Alina';
        DalomaHubertusLbl: Label 'DalomaHubertus';
        Sarah25145Lbl: Label 'Sarah25145';

    // ========================================
    // VENDOR NUMBERS
    // ========================================

    procedure GetVendorNo70001Tok(): Code[20]
    begin
        exit(VendorNo70001Tok);
    end;

    procedure GetVendorNo70002Tok(): Code[20]
    begin
        exit(VendorNo70002Tok);
    end;

    procedure GetVendorNo70003Tok(): Code[20]
    begin
        exit(VendorNo70003Tok);
    end;

    procedure GetVendorNo70004Tok(): Code[20]
    begin
        exit(VendorNo70004Tok);
    end;

    procedure GetVendorNo70005Tok(): Code[20]
    begin
        exit(VendorNo70005Tok);
    end;

    procedure GetVendorNo70007Tok(): Code[20]
    begin
        exit(VendorNo70007Tok);
    end;

    procedure GetVendorNo70008Tok(): Code[20]
    begin
        exit(VendorNo70008Tok);
    end;

    procedure GetVendorNo70009Tok(): Code[20]
    begin
        exit(VendorNo70009Tok);
    end;

    procedure GetVendorNo70010Tok(): Code[20]
    begin
        exit(VendorNo70010Tok);
    end;

    procedure GetVendorNo81301Tok(): Code[20]
    begin
        exit(VendorNo81301Tok);
    end;

    procedure GetVendorNo70011Tok(): Code[20]
    begin
        exit(VendorNo70011Tok);
    end;

    procedure GetVendorNo70012Tok(): Code[20]
    begin
        exit(VendorNo70012Tok);
    end;

    procedure GetVendorNo70014Tok(): Code[20]
    begin
        exit(VendorNo70014Tok);
    end;

    procedure GetVendorNo70015Tok(): Code[20]
    begin
        exit(VendorNo70015Tok);
    end;

    procedure GetVendorNo70016Tok(): Code[20]
    begin
        exit(VendorNo70016Tok);
    end;

    procedure GetVendorNo70019Tok(): Code[20]
    begin
        exit(VendorNo70019Tok);
    end;

    procedure GetVendorNo70021Tok(): Code[20]
    begin
        exit(VendorNo70021Tok);
    end;

    procedure GetVendorNo70022Tok(): Code[20]
    begin
        exit(VendorNo70022Tok);
    end;

    procedure GetVendorNo70023Tok(): Code[20]
    begin
        exit(VendorNo70023Tok);
    end;

    procedure GetVendorNo70024Tok(): Code[20]
    begin
        exit(VendorNo70024Tok);
    end;

    procedure GetVendorNo70025Tok(): Code[20]
    begin
        exit(VendorNo70025Tok);
    end;

    procedure GetVendorNo70026Tok(): Code[20]
    begin
        exit(VendorNo70026Tok);
    end;

    procedure GetVendorNo70027Tok(): Code[20]
    begin
        exit(VendorNo70027Tok);
    end;

    procedure GetVendorNo70028Tok(): Code[20]
    begin
        exit(VendorNo70028Tok);
    end;

    procedure GetVendorNo70029Tok(): Code[20]
    begin
        exit(VendorNo70029Tok);
    end;

    procedure GetVendorNo70031Tok(): Code[20]
    begin
        exit(VendorNo70031Tok);
    end;

    procedure GetVendorNo70032Tok(): Code[20]
    begin
        exit(VendorNo70032Tok);
    end;

    procedure GetVendorNo70033Tok(): Code[20]
    begin
        exit(VendorNo70033Tok);
    end;

    procedure GetVendorNo70035Tok(): Code[20]
    begin
        exit(VendorNo70035Tok);
    end;

    procedure GetVendorNo70048Tok(): Code[20]
    begin
        exit(VendorNo70048Tok);
    end;

    procedure GetVendorNo70049Tok(): Code[20]
    begin
        exit(VendorNo70049Tok);
    end;

    procedure GetVendorNo70069Tok(): Code[20]
    begin
        exit(VendorNo70069Tok);
    end;

    procedure GetVendorNo70074Tok(): Code[20]
    begin
        exit(VendorNo70074Tok);
    end;

    procedure GetVendorNo70075Tok(): Code[20]
    begin
        exit(VendorNo70075Tok);
    end;

    procedure GetVendorNo70076Tok(): Code[20]
    begin
        exit(VendorNo70076Tok);
    end;

    procedure GetVendorNo70077Tok(): Code[20]
    begin
        exit(VendorNo70077Tok);
    end;

    procedure GetVendorNo70078Tok(): Code[20]
    begin
        exit(VendorNo70078Tok);
    end;

    procedure GetVendorNo70079Tok(): Code[20]
    begin
        exit(VendorNo70079Tok);
    end;

    procedure GetVendorNo70080Tok(): Code[20]
    begin
        exit(VendorNo70080Tok);
    end;

    procedure GetVendorNo70081Tok(): Code[20]
    begin
        exit(VendorNo70081Tok);
    end;

    procedure GetVendorNo70082Tok(): Code[20]
    begin
        exit(VendorNo70082Tok);
    end;

    procedure GetVendorNo70083Tok(): Code[20]
    begin
        exit(VendorNo70083Tok);
    end;

    procedure GetVendorNo70084Tok(): Code[20]
    begin
        exit(VendorNo70084Tok);
    end;

    procedure GetVendorNo70085Tok(): Code[20]
    begin
        exit(VendorNo70085Tok);
    end;

    procedure GetVendorNo70086Tok(): Code[20]
    begin
        exit(VendorNo70086Tok);
    end;

    procedure GetVendorNo70087Tok(): Code[20]
    begin
        exit(VendorNo70087Tok);
    end;

    procedure GetVendorNo70088Tok(): Code[20]
    begin
        exit(VendorNo70088Tok);
    end;

    procedure GetVendorNo70089Tok(): Code[20]
    begin
        exit(VendorNo70089Tok);
    end;

    procedure GetVendorNo70090Tok(): Code[20]
    begin
        exit(VendorNo70090Tok);
    end;

    procedure GetVendorNo70200Tok(): Code[20]
    begin
        exit(VendorNo70200Tok);
    end;

    procedure GetVendorNo70300Tok(): Code[20]
    begin
        exit(VendorNo70300Tok);
    end;

    procedure GetVendorNo70301Tok(): Code[20]
    begin
        exit(VendorNo70301Tok);
    end;

    procedure GetVendorNo70302Tok(): Code[20]
    begin
        exit(VendorNo70302Tok);
    end;

    procedure GetVendorNo70303Tok(): Code[20]
    begin
        exit(VendorNo70303Tok);
    end;

    procedure GetVendorNo70304Tok(): Code[20]
    begin
        exit(VendorNo70304Tok);
    end;

    procedure GetVendorNo70305Tok(): Code[20]
    begin
        exit(VendorNo70305Tok);
    end;

    procedure GetVendorNo71001Tok(): Code[20]
    begin
        exit(VendorNo71001Tok);
    end;

    procedure GetVendorNo71002Tok(): Code[20]
    begin
        exit(VendorNo71002Tok);
    end;

    procedure GetVendorNo71005Tok(): Code[20]
    begin
        exit(VendorNo71005Tok);
    end;

    procedure GetVendorNo71007Tok(): Code[20]
    begin
        exit(VendorNo71007Tok);
    end;

    procedure GetVendorNo80400Tok(): Code[20]
    begin
        exit(VendorNo80400Tok);
    end;

    procedure GetVendorNo80679Tok(): Code[20]
    begin
        exit(VendorNo80679Tok);
    end;

    procedure GetVendorNo80717Tok(): Code[20]
    begin
        exit(VendorNo80717Tok);
    end;

    procedure GetVendorNo80814Tok(): Code[20]
    begin
        exit(VendorNo80814Tok);
    end;

    procedure GetVendorNo81116Tok(): Code[20]
    begin
        exit(VendorNo81116Tok);
    end;

    procedure GetVendorNo81142Tok(): Code[20]
    begin
        exit(VendorNo81142Tok);
    end;

    procedure GetVendorNo81174Tok(): Code[20]
    begin
        exit(VendorNo81174Tok);
    end;

    procedure GetVendorNo81288Tok(): Code[20]
    begin
        exit(VendorNo81288Tok);
    end;

    procedure GetVendorNoK00100Tok(): Code[20]
    begin
        exit(VendorNoK00100Tok);
    end;

    procedure GetVendorNo81328Tok(): Code[20]
    begin
        exit(VendorNo81328Tok);
    end;

    procedure GetVendorNo81319Tok(): Code[20]
    begin
        exit(VendorNo81319Tok);
    end;

    procedure GetVendorNo81275Tok(): Code[20]
    begin
        exit(VendorNo81275Tok);
    end;

    procedure GetVendorNo81332Tok(): Code[20]
    begin
        exit(VendorNo81332Tok);
    end;

    procedure GetVendorNo81335Tok(): Code[20]
    begin
        exit(VendorNo81335Tok);
    end;

    procedure GetVendorNo81307Tok(): Code[20]
    begin
        exit(VendorNo81307Tok);
    end;

    procedure GetVendorNo81313Tok(): Code[20]
    begin
        exit(VendorNo81313Tok);
    end;

    procedure GetVendorNo81049Tok(): Code[20]
    begin
        exit(VendorNo81049Tok);
    end;

    procedure GetVendorNo81253Tok(): Code[20]
    begin
        exit(VendorNo81253Tok);
    end;

    procedure GetVendorNo81267Tok(): Code[20]
    begin
        exit(VendorNo81267Tok);
    end;

    procedure GetVendorNo81211Tok(): Code[20]
    begin
        exit(VendorNo81211Tok);
    end;

    procedure GetVendorNo90000Tok(): Code[20]
    begin
        exit(VendorNo90000Tok);
    end;

    procedure GetVendorNo80300Tok(): Code[20]
    begin
        exit(VendorNo80300Tok);
    end;

    procedure GetVendorNo80553Tok(): Code[20]
    begin
        exit(VendorNo80553Tok);
    end;

    procedure GetVendorNo80663Tok(): Code[20]
    begin
        exit(VendorNo80663Tok);
    end;

    procedure GetVendorNo80771Tok(): Code[20]
    begin
        exit(VendorNo80771Tok);
    end;

    procedure GetVendorNo70013Tok(): Code[20]
    begin
        exit(VendorNo70013Tok);
    end;

    procedure GetVendorNo70017Tok(): Code[20]
    begin
        exit(VendorNo70017Tok);
    end;

    procedure GetVendorNo70018Tok(): Code[20]
    begin
        exit(VendorNo70018Tok);
    end;

    procedure GetVendorNo70020Tok(): Code[20]
    begin
        exit(VendorNo70020Tok);
    end;

    procedure GetVendorNo70030Tok(): Code[20]
    begin
        exit(VendorNo70030Tok);
    end;

    procedure GetVendorNo70034Tok(): Code[20]
    begin
        exit(VendorNo70034Tok);
    end;

    procedure GetVendorNo70036Tok(): Code[20]
    begin
        exit(VendorNo70036Tok);
    end;

    procedure GetVendorNo70100Tok(): Code[20]
    begin
        exit(VendorNo70100Tok);
    end;

    procedure GetVendorNo70102Tok(): Code[20]
    begin
        exit(VendorNo70102Tok);
    end;

    procedure GetVendorNo70308Tok(): Code[20]
    begin
        exit(VendorNo70308Tok);
    end;

    procedure GetVendorNo70309Tok(): Code[20]
    begin
        exit(VendorNo70309Tok);
    end;

    procedure GetVendorNo70310Tok(): Code[20]
    begin
        exit(VendorNo70310Tok);
    end;

    procedure GetVendorNo70311Tok(): Code[20]
    begin
        exit(VendorNo70311Tok);
    end;

    procedure GetVendorNo70312Tok(): Code[20]
    begin
        exit(VendorNo70312Tok);
    end;

    procedure GetVendorNo70313Tok(): Code[20]
    begin
        exit(VendorNo70313Tok);
    end;

    procedure GetVendorNo70314Tok(): Code[20]
    begin
        exit(VendorNo70314Tok);
    end;

    procedure GetVendorNo70315Tok(): Code[20]
    begin
        exit(VendorNo70315Tok);
    end;

    procedure GetVendorNo70318Tok(): Code[20]
    begin
        exit(VendorNo70318Tok);
    end;

    procedure GetVendorNo71000Tok(): Code[20]
    begin
        exit(VendorNo71000Tok);
    end;

    procedure GetVendorNo71003Tok(): Code[20]
    begin
        exit(VendorNo71003Tok);
    end;

    procedure GetVendorNo71004Tok(): Code[20]
    begin
        exit(VendorNo71004Tok);
    end;

    procedure GetVendorNo71006Tok(): Code[20]
    begin
        exit(VendorNo71006Tok);
    end;

    procedure GetVendorNo71008Tok(): Code[20]
    begin
        exit(VendorNo71008Tok);
    end;

    procedure GetVendorNo71009Tok(): Code[20]
    begin
        exit(VendorNo71009Tok);
    end;

    procedure GetVendorNoK00030Tok(): Code[20]
    begin
        exit(VendorNoK00030Tok);
    end;

    procedure GetVendorNoK00040Tok(): Code[20]
    begin
        exit(VendorNoK00040Tok);
    end;

    procedure GetVendorNoK00050Tok(): Code[20]
    begin
        exit(VendorNoK00050Tok);
    end;

    procedure GetVendorNoK00060Tok(): Code[20]
    begin
        exit(VendorNoK00060Tok);
    end;

    procedure GetVendorNoK00070Tok(): Code[20]
    begin
        exit(VendorNoK00070Tok);
    end;

    procedure GetVendorNoK00080Tok(): Code[20]
    begin
        exit(VendorNoK00080Tok);
    end;

    procedure GetVendorNoK00110Tok(): Code[20]
    begin
        exit(VendorNoK00110Tok);
    end;

    // ========================================
    // VENDOR COLOUR CODES
    // ========================================

    procedure GetVendorColour000Tok(): Code[35]
    begin
        exit(VendorColour000Tok);
    end;

    procedure GetVendorColour001Tok(): Code[35]
    begin
        exit(VendorColour001Tok);
    end;

    procedure GetVendorColour002Tok(): Code[35]
    begin
        exit(VendorColour002Tok);
    end;

    procedure GetVendorColour003Tok(): Code[35]
    begin
        exit(VendorColour003Tok);
    end;

    procedure GetVendorColour004Tok(): Code[35]
    begin
        exit(VendorColour004Tok);
    end;

    procedure GetVendorColour009Tok(): Code[35]
    begin
        exit(VendorColour009Tok);
    end;

    procedure GetVendorColour010Tok(): Code[35]
    begin
        exit(VendorColour010Tok);
    end;

    procedure GetVendorColour012Tok(): Code[35]
    begin
        exit(VendorColour012Tok);
    end;

    procedure GetVendorColour014Tok(): Code[35]
    begin
        exit(VendorColour014Tok);
    end;

    procedure GetVendorColour017Tok(): Code[35]
    begin
        exit(VendorColour017Tok);
    end;

    procedure GetVendorColour026Tok(): Code[35]
    begin
        exit(VendorColour026Tok);
    end;

    procedure GetVendorColour039Tok(): Code[35]
    begin
        exit(VendorColour039Tok);
    end;

    procedure GetVendorColourK123Tok(): Code[35]
    begin
        exit(VendorColourK123Tok);
    end;

    procedure GetVendorColourK1254Tok(): Code[35]
    begin
        exit(VendorColourK1254Tok);
    end;

    procedure GetVendorColourK23567Tok(): Code[35]
    begin
        exit(VendorColourK23567Tok);
    end;

    procedure GetVendorColourK2547Tok(): Code[35]
    begin
        exit(VendorColourK2547Tok);
    end;

    procedure GetVendorColourK4444Tok(): Code[35]
    begin
        exit(VendorColourK4444Tok);
    end;

    procedure GetVendorColourK5621Tok(): Code[35]
    begin
        exit(VendorColourK5621Tok);
    end;

    procedure GetVendorColourK6135Tok(): Code[35]
    begin
        exit(VendorColourK6135Tok);
    end;

    procedure GetVendorColourK8147Tok(): Code[35]
    begin
        exit(VendorColourK8147Tok);
    end;

    procedure GetVendorColourK9757Tok(): Code[35]
    begin
        exit(VendorColourK9757Tok);
    end;

    procedure GetVendorColourT99GGTok(): Code[35]
    begin
        exit(VendorColourT99GGTok);
    end;

    procedure GetVendorColour991Tok(): Code[35]
    begin
        exit(VendorColour991Tok);
    end;

    procedure GetVendorColour005Tok(): Code[35]
    begin
        exit(VendorColour005Tok);
    end;

    procedure GetVendorColour018Tok(): Code[35]
    begin
        exit(VendorColour018Tok);
    end;

    procedure GetVendorColour021Tok(): Code[35]
    begin
        exit(VendorColour021Tok);
    end;

    procedure GetVendorColour030Tok(): Code[35]
    begin
        exit(VendorColour030Tok);
    end;

    procedure GetVendorColour099Tok(): Code[35]
    begin
        exit(VendorColour099Tok);
    end;

    procedure GetVendorColour221Tok(): Code[35]
    begin
        exit(VendorColour221Tok);
    end;

    procedure GetVendorColour222Tok(): Code[35]
    begin
        exit(VendorColour222Tok);
    end;

    procedure GetVendorColour251Tok(): Code[35]
    begin
        exit(VendorColour251Tok);
    end;

    procedure GetVendorColour302Tok(): Code[35]
    begin
        exit(VendorColour302Tok);
    end;

    procedure GetVendorColour342Tok(): Code[35]
    begin
        exit(VendorColour342Tok);
    end;

    procedure GetVendorColour346Tok(): Code[35]
    begin
        exit(VendorColour346Tok);
    end;

    procedure GetVendorColour397Tok(): Code[35]
    begin
        exit(VendorColour397Tok);
    end;

    procedure GetVendorColour640Tok(): Code[35]
    begin
        exit(VendorColour640Tok);
    end;

    procedure GetVendorColour702Tok(): Code[35]
    begin
        exit(VendorColour702Tok);
    end;

    procedure GetVendorColour703Tok(): Code[35]
    begin
        exit(VendorColour703Tok);
    end;

    procedure GetVendorColour740Tok(): Code[35]
    begin
        exit(VendorColour740Tok);
    end;

    procedure GetVendorColour744Tok(): Code[35]
    begin
        exit(VendorColour744Tok);
    end;

    procedure GetVendorColour747Tok(): Code[35]
    begin
        exit(VendorColour747Tok);
    end;

    procedure GetVendorColour750Tok(): Code[35]
    begin
        exit(VendorColour750Tok);
    end;

    procedure GetVendorColour768Tok(): Code[35]
    begin
        exit(VendorColour768Tok);
    end;

    procedure GetVendorColour901Tok(): Code[35]
    begin
        exit(VendorColour901Tok);
    end;

    procedure GetVendorColour908Tok(): Code[35]
    begin
        exit(VendorColour908Tok);
    end;

    procedure GetVendorColour919Tok(): Code[35]
    begin
        exit(VendorColour919Tok);
    end;

    procedure GetVendorColour920Tok(): Code[35]
    begin
        exit(VendorColour920Tok);
    end;

    procedure GetVendorColour927Tok(): Code[35]
    begin
        exit(VendorColour927Tok);
    end;

    procedure GetVendorColour997Tok(): Code[35]
    begin
        exit(VendorColour997Tok);
    end;

    procedure GetVendorColour998Tok(): Code[35]
    begin
        exit(VendorColour998Tok);
    end;

    procedure GetVendorColour70001_WSTok(): Code[35]
    begin
        exit(VendorColour70001_WSTok);
    end;

    procedure GetVendorColourWS_HellLbl(): Code[35]
    begin
        exit(VendorColourWS_HellLbl);
    end;

    procedure GetVendorColour70001_GETok(): Code[35]
    begin
        exit(VendorColour70001_GETok);
    end;

    procedure GetVendorColourGE_NormalLbl(): Code[35]
    begin
        exit(VendorColourGE_NormalLbl);
    end;

    procedure GetVendorColourTest3Lbl(): Code[35]
    begin
        exit(VendorColourTest3Lbl);
    end;

    procedure GetVendorColourTEST5Tok(): Code[35]
    begin
        exit(VendorColourTEST5Tok);
    end;

    procedure GetVendorColourTEST6Tok(): Code[35]
    begin
        exit(VendorColourTEST6Tok);
    end;

    procedure GetVendorColour70001_BLTok(): Code[35]
    begin
        exit(VendorColour70001_BLTok);
    end;

    procedure GetVendorColourBL_DUNKELTok(): Code[35]
    begin
        exit(VendorColourBL_DUNKELTok);
    end;

    procedure GetVendorColourROSATok(): Code[35]
    begin
        exit(VendorColourROSATok);
    end;

    procedure GetVendorColourNEW_SILVERTok(): Code[35]
    begin
        exit(VendorColourNEW_SILVERTok);
    end;

    procedure GetVendorColour70001_GE_HETok(): Code[35]
    begin
        exit(VendorColour70001_GE_HETok);
    end;

    procedure GetVendorColour70014_0001Tok(): Code[35]
    begin
        exit(VendorColour70014_0001Tok);
    end;

    procedure GetVendorColour70014_0002Tok(): Code[35]
    begin
        exit(VendorColour70014_0002Tok);
    end;

    procedure GetVendorColour70014_0003Tok(): Code[35]
    begin
        exit(VendorColour70014_0003Tok);
    end;

    procedure GetVendorColour70014_0004Tok(): Code[35]
    begin
        exit(VendorColour70014_0004Tok);
    end;

    procedure GetVendorColour70001Tok(): Code[35]
    begin
        exit(VendorColour70001Tok);
    end;

    procedure GetVendorColour0815_6Tok(): Code[35]
    begin
        exit(VendorColour0815_6Tok);
    end;

    procedure GetVendorColour4711Tok(): Code[35]
    begin
        exit(VendorColour4711Tok);
    end;

    procedure GetVendorColour70014_0005Tok(): Code[35]
    begin
        exit(VendorColour70014_0005Tok);
    end;

    procedure GetVendorColour0920Tok(): Code[35]
    begin
        exit(VendorColour0920Tok);
    end;

    procedure GetVendorColour6221Tok(): Code[35]
    begin
        exit(VendorColour6221Tok);
    end;

    procedure GetVendorColour6905Tok(): Code[35]
    begin
        exit(VendorColour6905Tok);
    end;

    procedure GetVendorColourX49Tok(): Code[35]
    begin
        exit(VendorColourX49Tok);
    end;

    procedure GetVendorColourX46Tok(): Code[35]
    begin
        exit(VendorColourX46Tok);
    end;

    procedure GetVendorColour72Tok(): Code[35]
    begin
        exit(VendorColour72Tok);
    end;

    procedure GetVendorColour10Tok(): Code[35]
    begin
        exit(VendorColour10Tok);
    end;



    //next No
    procedure GetVendorNoICFNAGTok(): Code[20]
    begin
        exit(VendorNoICFNAGTok);
    end;

    procedure GetVendorNoICFNGMBHTok(): Code[20]
    begin
        exit(VendorNoICFNGMBHTok);
    end;

    // ========================================
    // VENDOR ITEM NUMBERS
    // ========================================

    procedure GetVendorItem1901500Tok(): Code[20]
    begin
        exit(VendorItem1901500Tok);
    end;

    procedure GetVendorItem32023Tok(): Code[20]
    begin
        exit(VendorItem32023Tok);
    end;



    procedure GetVendorItem37183137Tok(): Text[30]
    begin
        exit(VendorItem37183137Tok);
    end;

    procedure GetVendorItem040503Tok(): Code[20]
    begin
        exit(VendorItem040503Tok);
    end;

    procedure GetVendorItem1020099Tok(): Code[20]
    begin
        exit(VendorItem1020099Tok);
    end;

    procedure GetVendorItemTinaTok(): Code[20]
    begin
        exit(VendorItemTinaTok);
    end;

    procedure GetVendorItem5809850Tok(): Code[20]
    begin
        exit(VendorItem5809850Tok);
    end;

    procedure GetVendorItemProduct425baTok(): Text[50]
    begin
        exit(VendorItemProduct425baTok);
    end;

    procedure GetVendorItemProduct501LnTok(): Text[50]
    begin
        exit(VendorItemProduct501LnTok);
    end;

    procedure GetVendorItem1040224Tok(): Text[50]
    begin
        exit(VendorItem1040224Tok);
    end;

    procedure GetVendorItemProduct425DTok(): Text[50]
    begin
        exit(VendorItemProduct425DTok);
    end;

    procedure GetVendorItem08154711Tok(): Code[20]
    begin
        exit(VendorItem08154711Tok);
    end;

    procedure GetVendorItemBrittaTok(): Code[20]
    begin
        exit(VendorItemBrittaTok);
    end;

    procedure GetVendorItem080410Tok(): Code[20]
    begin
        exit(VendorItem080410Tok);
    end;

    procedure GetVendorItem101000911Tok(): Code[20]
    begin
        exit(VendorItem101000911Tok);
    end;

    procedure GetVendorItem51553903Tok(): Code[20]
    begin
        exit(VendorItem51553903Tok);
    end;

    procedure GetVendorItem5155390367Tok(): Code[20]
    begin
        exit(VendorItem5155390367Tok);
    end;

    procedure GetVendorItem12345Tok(): Code[20]
    begin
        exit(VendorItem12345Tok);
    end;

    procedure GetVendorItemJosefineTok(): Code[20]
    begin
        exit(VendorItemJosefineTok);
    end;

    procedure GetVendorItem0815Tok(): Code[20]
    begin
        exit(VendorItem0815Tok);
    end;

    procedure GetVendorItem12475Tok(): Code[20]
    begin
        exit(VendorItem12475Tok);
    end;

    procedure GetVendorItem72504Tok(): Code[20]
    begin
        exit(VendorItem72504Tok);
    end;

    procedure GetVendorItem1100308Tok(): Code[20]
    begin
        exit(VendorItem1100308Tok);
    end;

    procedure GetVendorItem4938Tok(): Code[20]
    begin
        exit(VendorItem4938Tok);
    end;

    procedure GetVendorItem918840Tok(): Code[20]
    begin
        exit(VendorItem918840Tok);
    end;

    procedure GetVendorItem110230Tok(): Code[20]
    begin
        exit(VendorItem110230Tok);
    end;

    procedure GetVendorItem867313Tok(): Code[20]
    begin
        exit(VendorItem867313Tok);
    end;

    procedure GetVendorItemB507Tok(): Code[20]
    begin
        exit(VendorItemB507Tok);
    end;

    procedure GetVendorItem060822Tok(): Code[20]
    begin
        exit(VendorItem060822Tok);
    end;

    procedure GetVendorItem4605Tok(): Code[20]
    begin
        exit(VendorItem4605Tok);
    end;

    procedure GetVendorItem91834Tok(): Code[20]
    begin
        exit(VendorItem91834Tok);
    end;

    procedure GetVendorItem0815123Tok(): Code[20]
    begin
        exit(VendorItem0815123Tok);
    end;

    procedure GetVendorItem1130002Tok(): Code[20]
    begin
        exit(VendorItem1130002Tok);
    end;

    procedure GetVendorItem1130007Tok(): Code[20]
    begin
        exit(VendorItem1130007Tok);
    end;

    procedure GetVendorItem050901Tok(): Code[20]
    begin
        exit(VendorItem050901Tok);
    end;

    procedure GetVendorItem38292001Tok(): Code[20]
    begin
        exit(VendorItem38292001Tok);
    end;

    procedure GetVendorItem22231Tok(): Code[20]
    begin
        exit(VendorItem22231Tok);
    end;

    procedure GetVendorItem10467Tok(): Code[20]
    begin
        exit(VendorItem10467Tok);
    end;



    procedure GetVendorItem3239045Tok(): Code[20]
    begin
        exit(VendorItem3239045Tok);
    end;

    procedure GetVendorItem3874Tok(): Code[20]
    begin
        exit(VendorItem3874Tok);
    end;

    procedure GetVendorItem4584234Tok(): Code[20]
    begin
        exit(VendorItem4584234Tok);
    end;

    procedure GetVendorItem0509012Tok(): Code[20]
    begin
        exit(VendorItem0509012Tok);
    end;

    procedure GetVendorItem9430968Tok(): Code[20]
    begin
        exit(VendorItem9430968Tok);
    end;

    procedure GetVendorItemALFTok(): Code[20]
    begin
        exit(VendorItemALFTok);
    end;

    procedure GetVendorItem2059Tok(): Code[20]
    begin
        exit(VendorItem2059Tok);
    end;

    procedure GetVendorItemTWITCHTok(): Code[20]
    begin
        exit(VendorItemTWITCHTok);
    end;

    procedure GetVendorItem21841BUFFALOTok(): Text[50]
    begin
        exit(VendorItem21841BUFFALOTok);
    end;

    procedure GetVendorItem10985Tok(): Code[20]
    begin
        exit(VendorItem10985Tok);
    end;

    procedure GetVendorItem85114Tok(): Code[20]
    begin
        exit(VendorItem85114Tok);
    end;

    procedure GetVendorItem110155Tok(): Code[20]
    begin
        exit(VendorItem110155Tok);
    end;

    procedure GetVendorItem07890797Tok(): Code[20]
    begin
        exit(VendorItem07890797Tok);
    end;

    procedure GetVendorItem470975Tok(): Code[20]
    begin
        exit(VendorItem470975Tok);
    end;

    procedure GetVendorItem5694301Tok(): Code[20]
    begin
        exit(VendorItem5694301Tok);
    end;

    procedure GetVendorItem5844Tok(): Code[20]
    begin
        exit(VendorItem5844Tok);
    end;

    procedure GetVendorItem080919Tok(): Code[20]
    begin
        exit(VendorItem080919Tok);
    end;

    procedure GetVendorItemHJ0100200Tok(): Code[20]
    begin
        exit(VendorItemHJ0100200Tok);
    end;

    procedure GetVendorItem728Tok(): Code[20]
    begin
        exit(VendorItem728Tok);
    end;

    procedure GetVendorItem752Tok(): Code[20]
    begin
        exit(VendorItem752Tok);
    end;

    procedure GetVendorItem812Tok(): Code[20]
    begin
        exit(VendorItem812Tok);
    end;

    procedure GetVendorItem228Tok(): Code[20]
    begin
        exit(VendorItem228Tok);
    end;

    procedure GetVendorItem5846Tok(): Code[20]
    begin
        exit(VendorItem5846Tok);
    end;

    procedure GetVendorItem5166211Tok(): Code[20]
    begin
        exit(VendorItem5166211Tok);
    end;

    procedure GetVendorItem123456789Tok(): Code[20]
    begin
        exit(VendorItem123456789Tok);
    end;

    procedure GetVendorItem90501Tok(): Code[20]
    begin
        exit(VendorItem90501Tok);
    end;

    procedure GetVendorItem863Tok(): Code[20]
    begin
        exit(VendorItem863Tok);
    end;

    procedure GetVendorItem2975Tok(): Code[20]
    begin
        exit(VendorItem2975Tok);
    end;

    procedure GetVendorItem0879Tok(): Code[20]
    begin
        exit(VendorItem0879Tok);
    end;

    procedure GetVendorItemMAXIMTok(): Code[20]
    begin
        exit(VendorItemMAXIMTok);
    end;

    procedure GetVendorItemM1801L502Tok(): Code[20]
    begin
        exit(VendorItemM1801L502Tok);
    end;

    procedure GetVendorItem585684Tok(): Code[20]
    begin
        exit(VendorItem585684Tok);
    end;

    procedure GetVendorItem765345Tok(): Code[20]
    begin
        exit(VendorItem765345Tok);
    end;

    procedure GetVendorItemTrJaTegernseeTok(): Text[30]
    begin
        exit(VendorItemTrJaTegernseeTok);
    end;

    procedure GetVendorItem123456Tok(): Code[20]
    begin
        exit(VendorItem123456Tok);
    end;

    procedure GetVendorItem10547Tok(): Code[20]
    begin
        exit(VendorItem10547Tok);
    end;

    procedure GetVendorItemGeorgWilhelmTok(): Text[30]
    begin
        exit(VendorItemGeorgWilhelmTok);
    end;

    procedure GetVendorItemCB101Tok(): Code[20]
    begin
        exit(VendorItemCB101Tok);
    end;

    procedure GetVendorItem87977657Tok(): Code[20]
    begin
        exit(VendorItem87977657Tok);
    end;

    procedure GetVendorItem2220000Tok(): Code[20]
    begin
        exit(VendorItem2220000Tok);
    end;

    procedure GetVendorItem603SEIDETok(): Code[20]
    begin
        exit(VendorItem603SEIDETok);
    end;

    procedure GetVendorItem343906Tok(): Code[20]
    begin
        exit(VendorItem343906Tok);
    end;

    procedure GetVendorItem080729Tok(): Code[20]
    begin
        exit(VendorItem080729Tok);
    end;

    procedure GetVendorItem201350601Tok(): Code[20]
    begin
        exit(VendorItem201350601Tok);
    end;

    procedure GetVendorItem20130527001Tok(): Text[30]
    begin
        exit(VendorItem20130527001Tok);
    end;

    procedure GetVendorItem2013051301Tok(): Code[20]
    begin
        exit(VendorItem2013051301Tok);
    end;

    procedure GetVendorItem452123Tok(): Code[20]
    begin
        exit(VendorItem452123Tok);
    end;

    procedure GetVendorItem12345679869887Tok(): Text[50]
    begin
        exit(VendorItem12345679869887Tok);
    end;

    procedure GetVendorItem201306200001Tok(): Text[50]
    begin
        exit(VendorItem201306200001Tok);
    end;

    procedure GetVendorItem945678Tok(): Code[20]
    begin
        exit(VendorItem945678Tok);
    end;

    procedure GetVendorItem123456988965Tok(): Text[50]
    begin
        exit(VendorItem123456988965Tok);
    end;

    procedure GetVendorItem447788LL99LTok(): Text[50]
    begin
        exit(VendorItem447788LL99LTok);
    end;

    procedure GetVendorItem2013110901Tok(): Code[20]
    begin
        exit(VendorItem2013110901Tok);
    end;

    procedure GetVendorItemQWRADVTok(): Code[20]
    begin
        exit(VendorItemQWRADVTok);
    end;

    procedure GetVendorItem2012121201Tok(): Code[20]
    begin
        exit(VendorItem2012121201Tok);
    end;

    procedure GetVendorItem2014062501Tok(): Code[20]
    begin
        exit(VendorItem2014062501Tok);
    end;

    procedure GetVendorItem2014070701Tok(): Code[20]
    begin
        exit(VendorItem2014070701Tok);
    end;

    procedure GetVendorItem2014073001Tok(): Code[20]
    begin
        exit(VendorItem2014073001Tok);
    end;

    procedure GetVendorItemFSBBGRJTok(): Code[20]
    begin
        exit(VendorItemFSBBGRJTok);
    end;

    procedure GetVendorItem2015071701Tok(): Code[20]
    begin
        exit(VendorItem2015071701Tok);
    end;

    procedure GetVendorItemTFD1507311Tok(): Code[20]
    begin
        exit(VendorItemTFD1507311Tok);
    end;

    procedure GetVendorItem1605889Tok(): Code[20]
    begin
        exit(VendorItem1605889Tok);
    end;

    procedure GetVendorItem2015093003Tok(): Code[20]
    begin
        exit(VendorItem2015093003Tok);
    end;

    procedure GetVendorItem2015093004Tok(): Code[20]
    begin
        exit(VendorItem2015093004Tok);
    end;

    procedure GetVendorItem2015093005Tok(): Code[20]
    begin
        exit(VendorItem2015093005Tok);
    end;

    procedure GetVendorItem20150930003Tok(): Text[50]
    begin
        exit(VendorItem20150930003Tok);
    end;

    procedure GetVendorItem0815SUMMERCHICTok(): Text[50]
    begin
        exit(VendorItem0815SUMMERCHICTok);
    end;

    procedure GetVendorItem0916WINTERCHICTok(): Text[50]
    begin
        exit(VendorItem0916WINTERCHICTok);
    end;

    procedure GetVendorItemTESTTHKTok(): Code[20]
    begin
        exit(VendorItemTESTTHKTok);
    end;

    procedure GetVendorItemTFD160129P1Tok(): Text[50]
    begin
        exit(VendorItemTFD160129P1Tok);
    end;

    procedure GetVendorItem25022016Tok(): Code[20]
    begin
        exit(VendorItem25022016Tok);
    end;

    procedure GetVendorItem12347789ITok(): Code[20]
    begin
        exit(VendorItem12347789ITok);
    end;

    procedure GetVendorItemSH001234Tok(): Code[20]
    begin
        exit(VendorItemSH001234Tok);
    end;

    procedure GetVendorItem20160704Tok(): Code[20]
    begin
        exit(VendorItem20160704Tok);
    end;

    procedure GetVendorItem32023ATok(): Code[20]
    begin
        exit(VendorItem32023ATok);
    end;

    procedure GetVendorItem54023Tok(): Code[20]
    begin
        exit(VendorItem54023Tok);
    end;

    procedure GetVendorItem89045Tok(): Code[20]
    begin
        exit(VendorItem89045Tok);
    end;

    procedure GetVendorItem25074Tok(): Code[20]
    begin
        exit(VendorItem25074Tok);
    end;

    procedure GetVendorItem64015Tok(): Code[20]
    begin
        exit(VendorItem64015Tok);
    end;

    procedure GetVendorItem609064Tok(): Code[20]
    begin
        exit(VendorItem609064Tok);
    end;

    procedure GetVendorItem609065Tok(): Code[20]
    begin
        exit(VendorItem609065Tok);
    end;

    procedure GetVendorItem67130Tok(): Code[20]
    begin
        exit(VendorItem67130Tok);
    end;

    procedure GetVendorItemG813Tok(): Code[20]
    begin
        exit(VendorItemG813Tok);
    end;

    procedure GetVendorItem1850Tok(): Code[20]
    begin
        exit(VendorItem1850Tok);
    end;

    procedure GetVendorItem6000Tok(): Code[20]
    begin
        exit(VendorItem6000Tok);
    end;

    procedure GetVendorItem0945988Tok(): Code[20]
    begin
        exit(VendorItem0945988Tok);
    end;

    procedure GetVendorItemS2547Tok(): Code[20]
    begin
        exit(VendorItemS2547Tok);
    end;

    procedure GetVendorItemS56473Tok(): Code[20]
    begin
        exit(VendorItemS56473Tok);
    end;

    procedure GetVendorItemS36547Tok(): Code[20]
    begin
        exit(VendorItemS36547Tok);
    end;

    procedure GetVendorItemTESTMTH123Tok(): Code[20]
    begin
        exit(VendorItemTESTMTH123Tok);
    end;

    procedure GetVendorItemTESTMTH234Tok(): Code[20]
    begin
        exit(VendorItemTESTMTH234Tok);
    end;

    procedure GetVendorItemTESTMTH345Tok(): Code[20]
    begin
        exit(VendorItemTESTMTH345Tok);
    end;

    procedure GetVendorItemPU764217842187Tok(): Text[30]
    begin
        exit(VendorItemPU764217842187Tok);
    end;

    procedure GetVendorItemKN105Tok(): Code[20]
    begin
        exit(VendorItemKN105Tok);
    end;

    procedure GetVendorItem016546512Tok(): Code[20]
    begin
        exit(VendorItem016546512Tok);
    end;

    procedure GetVendorItem01234567Tok(): Code[20]
    begin
        exit(VendorItem01234567Tok);
    end;

    procedure GetVendorItem20100419Tok(): Code[20]
    begin
        exit(VendorItem20100419Tok);
    end;

    procedure GetVendorItemCloth123456Tok(): Text[30]
    begin
        exit(VendorItemCloth123456Tok);
    end;

    procedure GetVendorItem20120111Tok(): Code[20]
    begin
        exit(VendorItem20120111Tok);
    end;

    procedure GetVendorItem201211281Tok(): Code[20]
    begin
        exit(VendorItem201211281Tok);
    end;

    procedure GetVendorItem201211282Tok(): Code[20]
    begin
        exit(VendorItem201211282Tok);
    end;

    procedure GetVendorItem201211283Tok(): Code[20]
    begin
        exit(VendorItem201211283Tok);
    end;

    procedure GetVendorItem201211284Tok(): Code[20]
    begin
        exit(VendorItem201211284Tok);
    end;

    procedure GetVendorItem201211291Tok(): Code[20]
    begin
        exit(VendorItem201211291Tok);
    end;

    procedure GetVendorItem2012113001Tok(): Code[20]
    begin
        exit(VendorItem2012113001Tok);
    end;

    procedure GetVendorItem1111Tok(): Code[20]
    begin
        exit(VendorItem1111Tok);
    end;

    procedure GetVendorItemDDDDTok(): Code[20]
    begin
        exit(VendorItemDDDDTok);
    end;

    procedure GetVendorItem114455Tok(): Code[20]
    begin
        exit(VendorItem114455Tok);
    end;

    procedure GetVendorItem7799666Tok(): Code[20]
    begin
        exit(VendorItem7799666Tok);
    end;

    procedure GetVendorItem1234555Tok(): Code[20]
    begin
        exit(VendorItem1234555Tok);
    end;

    procedure GetVendorItemTEST99Tok(): Code[20]
    begin
        exit(VendorItemTEST99Tok);
    end;

    procedure GetVendorItem123569879663Tok(): Text[30]
    begin
        exit(VendorItem123569879663Tok);
    end;

    // ========================================
    // SPECIAL LABELS
    // ========================================

    procedure GetAlinaLbl(): Text[50]
    begin
        exit(AlinaLbl);
    end;

    procedure GetDalomaHubertusLbl(): Code[20]
    begin
        exit(DalomaHubertusLbl);
    end;

    procedure GetSarah25145Lbl(): Text[50]
    begin
        exit(Sarah25145Lbl);
    end;
}