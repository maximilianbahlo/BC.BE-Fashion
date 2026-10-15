namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5241264 "Vendor No/Colour Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // VENDOR COLOUR CODES
        // ========================================
        VendorColour000Tok: Label '000', Locked = true, MaxLength = 35;
        VendorColour001Tok: Label '001', Locked = true, MaxLength = 35;
        VendorColour002Tok: Label '002', Locked = true, MaxLength = 35;
        VendorColour003Tok: Label '003', Locked = true, MaxLength = 35;
        VendorColour004Tok: Label '004', Locked = true, MaxLength = 35;
        VendorColour005Tok: Label '005', Locked = true, MaxLength = 35;
        VendorColour009Tok: Label '009', Locked = true, MaxLength = 35;
        VendorColour010Tok: Label '010', Locked = true, MaxLength = 35;
        VendorColour10Tok: Label '10', Locked = true, MaxLength = 35;
        VendorColour012Tok: Label '012', Locked = true, MaxLength = 35;
        VendorColour014Tok: Label '014', Locked = true, MaxLength = 35;
        VendorColour017Tok: Label '017', Locked = true, MaxLength = 35;
        VendorColour018Tok: Label '018', Locked = true, MaxLength = 35;
        VendorColour021Tok: Label '021', Locked = true, MaxLength = 35;
        VendorColour026Tok: Label '026', Locked = true, MaxLength = 35;
        VendorColour030Tok: Label '030', Locked = true, MaxLength = 35;
        VendorColour039Tok: Label '039', Locked = true, MaxLength = 35;
        VendorColour0815_6Tok: Label '0815-6', Locked = true, MaxLength = 35;
        VendorColour0920Tok: Label '0920', Locked = true, MaxLength = 35;
        VendorColour099Tok: Label '099', Locked = true, MaxLength = 35;
        VendorColour221Tok: Label '221', Locked = true, MaxLength = 35;
        VendorColour222Tok: Label '222', Locked = true, MaxLength = 35;
        VendorColour251Tok: Label '251', Locked = true, MaxLength = 35;
        VendorColour302Tok: Label '302', Locked = true, MaxLength = 35;
        VendorColour342Tok: Label '342', Locked = true, MaxLength = 35;
        VendorColour346Tok: Label '346', Locked = true, MaxLength = 35;
        VendorColour397Tok: Label '397', Locked = true, MaxLength = 35;
        VendorColour4711Tok: Label '4711', Locked = true, MaxLength = 35;
        VendorColour6221Tok: Label '6221', Locked = true, MaxLength = 35;
        VendorColour640Tok: Label '640', Locked = true, MaxLength = 35;
        VendorColour6905Tok: Label '6905', Locked = true, MaxLength = 35;
        VendorColour70001_BLTok: Label '70001-BL', Locked = true, MaxLength = 35;
        VendorColour70001_GETok: Label '70001-GE', Locked = true, MaxLength = 35;
        VendorColour70001_GE_HETok: Label '70001-GE-HE', Locked = true, MaxLength = 35;
        VendorColour70001_WSTok: Label '70001-WS', Locked = true, MaxLength = 35;
        VendorColour70001Tok: Label '70001', Locked = true, MaxLength = 35;
        VendorColour70014_0001Tok: Label '70014-0001', Locked = true, MaxLength = 35;
        VendorColour70014_0002Tok: Label '70014_0002', Locked = true, MaxLength = 35;
        VendorColour70014_0003Tok: Label '70014_0003', Locked = true, MaxLength = 35;
        VendorColour70014_0004Tok: Label '70014_0004', Locked = true, MaxLength = 35;
        VendorColour70014_0005Tok: Label '70014_0005', Locked = true, MaxLength = 35;
        VendorColour702Tok: Label '702', Locked = true, MaxLength = 35;
        VendorColour703Tok: Label '703', Locked = true, MaxLength = 35;
        VendorColour72Tok: Label '72', Locked = true, MaxLength = 35;
        VendorColour740Tok: Label '740', Locked = true, MaxLength = 35;
        VendorColour744Tok: Label '744', Locked = true, MaxLength = 35;
        VendorColour747Tok: Label '747', Locked = true, MaxLength = 35;
        VendorColour750Tok: Label '750', Locked = true, MaxLength = 35;
        VendorColour768Tok: Label '768', Locked = true, MaxLength = 35;
        VendorColour901Tok: Label '901', Locked = true, MaxLength = 35;
        VendorColour908Tok: Label '908', Locked = true, MaxLength = 35;
        VendorColour919Tok: Label '919', Locked = true, MaxLength = 35;
        VendorColour920Tok: Label '920', Locked = true, MaxLength = 35;
        VendorColour927Tok: Label '927', Locked = true, MaxLength = 35;
        VendorColour991Tok: Label '991', Locked = true, MaxLength = 35;
        VendorColour997Tok: Label '997', Locked = true, MaxLength = 35;
        VendorColour998Tok: Label '998', Locked = true, MaxLength = 35;
        VendorColourBL_DUNKELTok: Label 'BL-DUNKEL', Locked = true, MaxLength = 35;
        VendorColourGE_NormalLbl: Label 'GE-Normal', MaxLength = 35;
        VendorColourK123Tok: Label 'K-123', Locked = true, MaxLength = 35;
        VendorColourK1254Tok: Label 'K-1254', Locked = true, MaxLength = 35;
        VendorColourK23567Tok: Label 'K-23567', Locked = true, MaxLength = 35;
        VendorColourK2547Tok: Label 'K-2547', Locked = true, MaxLength = 35;
        VendorColourK4444Tok: Label 'K-4444', Locked = true, MaxLength = 35;
        VendorColourK5621Tok: Label 'K-5621', Locked = true, MaxLength = 35;
        VendorColourK6135Tok: Label 'K-6135', Locked = true, MaxLength = 35;
        VendorColourK8147Tok: Label 'K-8147', Locked = true, MaxLength = 35;
        VendorColourK9757Tok: Label 'K-9757', Locked = true, MaxLength = 35;
        VendorColourNEW_SILVERTok: Label 'NEW SILVER', Locked = true, MaxLength = 35;
        VendorColourROSATok: Label 'ROSA', Locked = true, MaxLength = 35;
        VendorColourT99GGTok: Label 'T99GG', Locked = true, MaxLength = 35;
        VendorColourTest3Lbl: Label 'Test3', MaxLength = 35;
        VendorColourTEST5Tok: Label 'TEST5', Locked = true, MaxLength = 35;
        VendorColourTEST6Tok: Label 'TEST6', Locked = true, MaxLength = 35;
        VendorColourWS_HellLbl: Label 'WS-Hell', MaxLength = 35;
        VendorColourX46Tok: Label 'X46', Locked = true, MaxLength = 35;
        VendorColourX49Tok: Label 'X49', Locked = true, MaxLength = 35;

        // ========================================
        // VENDOR ITEM NUMBERS
        // ========================================
        VendorItem016546512Tok: Label 'VendorItem016546512', Locked = true, MaxLength = 20;
        VendorItem050901Tok: Label 'VendorItem050901', Locked = true, MaxLength = 20;
        VendorItem0509012Tok: Label 'VendorItem0509012', Locked = true, MaxLength = 20;
        VendorItem060822Tok: Label 'VendorItem060822', Locked = true, MaxLength = 20;
        VendorItem080410Tok: Label 'VendorItem080410', Locked = true, MaxLength = 20;
        VendorItem080729Tok: Label 'VendorItem080729', Locked = true, MaxLength = 20;
        VendorItem0815123Tok: Label 'VendorItem0815123', Locked = true, MaxLength = 20;
        VendorItem0879Tok: Label 'VendorItem0879', Locked = true, MaxLength = 20;
        VendorItem0945988Tok: Label 'VendorItem0945988', Locked = true, MaxLength = 20;
        VendorItem1040224Tok: Label 'VendorItem1040224', Locked = true, MaxLength = 50;
        VendorItem10467Tok: Label 'VendorItem10467', Locked = true, MaxLength = 20;
        VendorItem10547Tok: Label 'VendorItem10547', Locked = true, MaxLength = 20;
        VendorItem10985Tok: Label 'VendorItem10985', Locked = true, MaxLength = 20;
        VendorItem101000911Tok: Label 'VendorItem101000911', Locked = true, MaxLength = 20;
        VendorItem1100308Tok: Label 'VendorItem1100308', Locked = true, MaxLength = 20;
        VendorItem110155Tok: Label 'VendorItem110155', Locked = true, MaxLength = 20;
        VendorItem110230Tok: Label 'VendorItem110230', Locked = true, MaxLength = 20;
        VendorItem1111Tok: Label 'VendorItem1111', Locked = true, MaxLength = 20;
        VendorItem1130002Tok: Label 'VendorItem1130002', Locked = true, MaxLength = 20;
        VendorItem1130007Tok: Label 'VendorItem1130007', Locked = true, MaxLength = 20;
        VendorItem12345Tok: Label 'VendorItem12345', Locked = true, MaxLength = 20;
        VendorItem123456Tok: Label 'VendorItem123456', Locked = true, MaxLength = 20;

#pragma warning disable AA0240
        VendorItem12345679869887Tok: Label 'VendorItem12345679869887', Locked = true, MaxLength = 50;
#pragma warning restore AA0240
        VendorItem12347789ITok: Label 'VendorItem12347789I', Locked = true, MaxLength = 20;
        VendorItem12475Tok: Label 'VendorItem12475', Locked = true, MaxLength = 20;
        VendorItem1850Tok: Label 'VendorItem1850', Locked = true, MaxLength = 20;
        VendorItem20100419Tok: Label 'VendorItem20100419', Locked = true, MaxLength = 20;
        VendorItem20120111Tok: Label 'VendorItem20120111', Locked = true, MaxLength = 20;
        VendorItem2012113001Tok: Label 'VendorItem2012113001', Locked = true, MaxLength = 20;
        VendorItem2012121201Tok: Label 'VendorItem2012121201', Locked = true, MaxLength = 20;
        VendorItem201211281Tok: Label 'VendorItem201211281', Locked = true, MaxLength = 20;
        VendorItem201211282Tok: Label 'VendorItem201211282', Locked = true, MaxLength = 20;
        VendorItem201211283Tok: Label 'VendorItem201211283', Locked = true, MaxLength = 20;
        VendorItem201211291Tok: Label 'VendorItem201211291', Locked = true, MaxLength = 20;
#pragma warning disable AA0240
        VendorItem20130527001Tok: Label 'VendorItem20130527001', Locked = true, MaxLength = 30;
        VendorItem201306200001Tok: Label 'VendorItem201306200001', Locked = true, MaxLength = 50;
#pragma warning restore AA0240

        VendorItem2013110901Tok: Label 'VendorItem2013110901', Locked = true, MaxLength = 20;
#pragma warning disable AA0240
        VendorItem20150930003Tok: Label 'VendorItem20150930003', Locked = true, MaxLength = 50;
#pragma warning restore AA0240
        VendorItem20160704Tok: Label 'VendorItem20160704', Locked = true, MaxLength = 20;
        VendorItem2059Tok: Label 'VendorItem2059', Locked = true, MaxLength = 20;
        VendorItem21841BUFFALOTok: Label 'VendorItem21841BUFFALO', Locked = true, MaxLength = 50;
        VendorItem2220000Tok: Label 'VendorItem2220000', Locked = true, MaxLength = 20;
        VendorItem22231Tok: Label 'VendorItem22231', Locked = true, MaxLength = 20;
        VendorItem228Tok: Label 'VendorItem228', Locked = true, MaxLength = 20;
        VendorItem25074Tok: Label 'VendorItem25074', Locked = true, MaxLength = 20;
        VendorItem2975Tok: Label 'VendorItem2975', Locked = true, MaxLength = 20;
        VendorItem32023Tok: Label 'VendorItem32023', Locked = true, MaxLength = 20;
        VendorItem3239045Tok: Label 'VendorItem3239045', Locked = true, MaxLength = 20;
        VendorItem343906Tok: Label 'VendorItem343906', Locked = true, MaxLength = 20;
        VendorItem37183137Tok: Label 'VendorItem37183137', Locked = true, MaxLength = 30;
        VendorItem38292001Tok: Label 'VendorItem38292001', Locked = true, MaxLength = 20;
        VendorItem3874Tok: Label 'VendorItem3874', Locked = true, MaxLength = 20;
        VendorItem452123Tok: Label 'VendorItem452123', Locked = true, MaxLength = 20;
        VendorItem4584234Tok: Label 'VendorItem4584234', Locked = true, MaxLength = 20;
        VendorItem4605Tok: Label 'VendorItem4605', Locked = true, MaxLength = 20;
        VendorItem470975Tok: Label 'VendorItem470975', Locked = true, MaxLength = 20;
        VendorItem4938Tok: Label 'VendorItem4938', Locked = true, MaxLength = 20;
        VendorItem5166211Tok: Label 'VendorItem5166211', Locked = true, MaxLength = 20;
        VendorItem51553903Tok: Label 'VendorItem51553903', Locked = true, MaxLength = 20;
        VendorItem5155390367Tok: Label 'VendorItem5155390367', Locked = true, MaxLength = 20;
        VendorItem54023Tok: Label 'VendorItem54023', Locked = true, MaxLength = 20;
        VendorItem585684Tok: Label 'VendorItem585684', Locked = true, MaxLength = 20;
        VendorItem5809850Tok: Label 'VendorItem5809850', Locked = true, MaxLength = 20;
        VendorItem5844Tok: Label 'VendorItem5844', Locked = true, MaxLength = 20;
        VendorItem5846Tok: Label 'VendorItem5846', Locked = true, MaxLength = 20;
        VendorItem603SEIDETok: Label 'VendorItem603SEIDE', Locked = true, MaxLength = 20;
        VendorItem6000Tok: Label 'VendorItem6000', Locked = true, MaxLength = 20;
        VendorItem64015Tok: Label 'VendorItem64015', Locked = true, MaxLength = 20;
        VendorItem67130Tok: Label 'VendorItem67130', Locked = true, MaxLength = 20;
        VendorItem72504Tok: Label 'VendorItem72504', Locked = true, MaxLength = 20;
        VendorItem728Tok: Label 'VendorItem728', Locked = true, MaxLength = 20;
        VendorItem752Tok: Label 'VendorItem752', Locked = true, MaxLength = 20;
        VendorItem765345Tok: Label 'VendorItem765345', Locked = true, MaxLength = 20;
        VendorItem812Tok: Label 'VendorItem812', Locked = true, MaxLength = 20;
        VendorItem85114Tok: Label 'VendorItem85114', Locked = true, MaxLength = 20;
        VendorItem863Tok: Label 'VendorItem863', Locked = true, MaxLength = 20;
        VendorItem867313Tok: Label 'VendorItem867313', Locked = true, MaxLength = 20;
        VendorItem87977657Tok: Label 'VendorItem87977657', Locked = true, MaxLength = 20;
        VendorItem89045Tok: Label 'VendorItem89045', Locked = true, MaxLength = 20;
        VendorItem90501Tok: Label 'VendorItem90501', Locked = true, MaxLength = 20;
        VendorItem9430968Tok: Label 'VendorItem9430968', Locked = true, MaxLength = 20;
        VendorItem918840Tok: Label 'VendorItem918840', Locked = true, MaxLength = 20;
        VendorItem91834Tok: Label 'VendorItem91834', Locked = true, MaxLength = 20;
        VendorItemALFTok: Label 'VendorItemALF', Locked = true, MaxLength = 20;
        VendorItemB507Tok: Label 'VendorItemB507', Locked = true, MaxLength = 20;
        VendorItemBrittaTok: Label 'VendorItemBritta', Locked = true, MaxLength = 20;
        VendorItemCB101Tok: Label 'VendorItemCB101', Locked = true, MaxLength = 20;
        VendorItemCloth123456Tok: Label 'VendorItemCloth123456', Locked = true, MaxLength = 30;
        VendorItemFSBBGRJTok: Label 'VendorItemFSBBGRJ', Locked = true, MaxLength = 20;
        VendorItemG813Tok: Label 'VendorItemG813', Locked = true, MaxLength = 20;
        VendorItemGeorgWilhelmTok: Label 'VendorItemGeorgWilhelm', Locked = true, MaxLength = 30;
        VendorItemHJ0100200Tok: Label 'VendorItemHJ0100200', Locked = true, MaxLength = 20;
        VendorItemJosefineTok: Label 'VendorItemJosefine', Locked = true, MaxLength = 20;
        VendorItemM1801L502Tok: Label 'VendorItemM1801L502', Locked = true, MaxLength = 20;
        VendorItemMAXIMTok: Label 'VendorItemMAXIM', Locked = true, MaxLength = 20;
        VendorItemProduct425baTok: Label 'VendorItemProduct425ba', Locked = true, MaxLength = 50;
        VendorItemProduct425DTok: Label 'VendorItemProduct425D', Locked = true, MaxLength = 50;
        VendorItemProduct501LnTok: Label 'VendorItemProduct501Ln', Locked = true, MaxLength = 50;
#pragma warning disable AA0240
        VendorItemPU764217842187Tok: Label 'VendorItemPU764217842187', Locked = true, MaxLength = 30;
#pragma warning restore AA0240
        VendorItemSH001234Tok: Label 'VendorItemSH001234', Locked = true, MaxLength = 20;
        VendorItemTESTTHKTok: Label 'VendorItemTESTTHK', Locked = true, MaxLength = 20;
        VendorItemTFD1507311Tok: Label 'VendorItemTFD1507311', Locked = true, MaxLength = 20;
        VendorItemTFD160129P1Tok: Label 'VendorItemTFD160129P1', Locked = true, MaxLength = 50;
        VendorItemTinaTok: Label 'VendorItemTina', Locked = true, MaxLength = 20;
        VendorItemTrJaTegernseeTok: Label 'VendorItemTrJaTegernsee', Locked = true, MaxLength = 30;
        VendorItemTWITCHTok: Label 'VendorItemTWITCH', Locked = true, MaxLength = 20;

        // ========================================
        // SPECIAL LABELS
        // ========================================
        DalomaHubertusLbl: Label 'DalomaHubertus', MaxLength = 20;
        Sarah25145Lbl: Label 'Sarah25145', MaxLength = 50;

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
    // ========================================
    // VENDOR ITEM NUMBERS
    // ========================================

    procedure GetVendorItem32023Tok(): Code[20]
    begin
        exit(VendorItem32023Tok);
    end;

    procedure GetVendorItem37183137Tok(): Text[30]
    begin
        exit(VendorItem37183137Tok);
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

    procedure GetVendorItem470975Tok(): Code[20]
    begin
        exit(VendorItem470975Tok);
    end;

    procedure GetVendorItem5844Tok(): Code[20]
    begin
        exit(VendorItem5844Tok);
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

    procedure GetVendorItem20130527001Tok(): Text[30]
    begin
        exit(VendorItem20130527001Tok);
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

    procedure GetVendorItem2013110901Tok(): Code[20]
    begin
        exit(VendorItem2013110901Tok);
    end;

    procedure GetVendorItem2012121201Tok(): Code[20]
    begin
        exit(VendorItem2012121201Tok);
    end;

    procedure GetVendorItemFSBBGRJTok(): Code[20]
    begin
        exit(VendorItemFSBBGRJTok);
    end;

    procedure GetVendorItemTFD1507311Tok(): Code[20]
    begin
        exit(VendorItemTFD1507311Tok);
    end;

    procedure GetVendorItem20150930003Tok(): Text[50]
    begin
        exit(VendorItem20150930003Tok);
    end;

    procedure GetVendorItemTESTTHKTok(): Code[20]
    begin
        exit(VendorItemTESTTHKTok);
    end;

    procedure GetVendorItemTFD160129P1Tok(): Text[50]
    begin
        exit(VendorItemTFD160129P1Tok);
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

    procedure GetVendorItemPU764217842187Tok(): Text[30]
    begin
        exit(VendorItemPU764217842187Tok);
    end;

    procedure GetVendorItem016546512Tok(): Code[20]
    begin
        exit(VendorItem016546512Tok);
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

    // ========================================
    // SPECIAL LABELS
    // ========================================

    procedure GetDalomaHubertusLbl(): Code[20]
    begin
        exit(DalomaHubertusLbl);
    end;

    procedure GetSarah25145Lbl(): Text[50]
    begin
        exit(Sarah25145Lbl);
    end;
}
