namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240972 "FD Create Vendor Colour"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Vendor Colour" = RIMD;

    var
        BETFNVendorColourGlobal: Record "BET FN Vendor Colour";
        VendorModule: Codeunit "Create Vendor";
        ColourModule: Codeunit "Create Colour";
        VendorNoColourLabels: Codeunit "Vendor No/Colour Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateVendorColoursForFashionEmpireGmbH();
        CreateVendorColoursForTrendSportschuheGmbH();
        CreateVendorColoursForFashionTextileAG();
        CreateVendorColoursForStilvollModeGmbH();
        CreateVendorColoursForHempelSportschuheGMBH();
        CreateVendorColoursForStyleSocksDOO();
        CreateVendorColoursForGlanzUndGlamourAG();
        CreateVendorColoursForAlpinesSPA();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateVendorColoursForHauteHassan();
        CreateVendorColoursForHerrenhemdGmbHCoKG();
    end;


    local procedure CreateVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; VendorNo: Code[20]; VendorColourCode: Code[35]; ColourCode: Code[35])
    begin
        if BETFNVendorColour.Get(VendorNo, VendorColourCode) then
            exit;
        BETFNVendorColour.Init();
        BETFNVendorColour.Validate("Vendor No.", VendorNo);
        BETFNVendorColour.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColour.Validate("Colour Code", ColourCode);
        BETFNVendorColour.Insert(true);
    end;


    procedure CreateVendorColoursForFashionEmpireGmbH() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour003Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour004Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour009Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour010Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour012Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour014Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour017Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour026Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour039Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK123Tok(), ColourModule.CreateColourVantablack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK1254Tok(), ColourModule.CreateColourLightGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK23567Tok(), ColourModule.CreateColourBeige());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK2547Tok(), ColourModule.CreateColourLightGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK4444Tok(), ColourModule.CreateColourOlive());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK5621Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK6135Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK8147Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourK9757Tok(), ColourModule.CreateColourBeige());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColourT99GGTok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour70014_0001Tok(), ColourModule.CreateColourVantablack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour70014_0002Tok(), ColourModule.CreateColourBeige());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour70014_0003Tok(), ColourModule.CreateColourLightGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour70014_0004Tok(), ColourModule.CreateColourOlive());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoColourLabels.GetVendorColour70014_0005Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForHauteHassan(): List of [Code[35]]
    var
        ResultList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHauteHassan(), VendorNoColourLabels.GetVendorColour991Tok(), '');

        ResultList.Add(BETFNVendorColourGlobal."Vendor No.");
        ResultList.Add(BETFNVendorColourGlobal."Vendor Colour Code");
        exit(ResultList);
    end;

    procedure CreateVendorColoursForTrendSportschuheGmbH() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour005Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour018Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour021Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour030Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour099Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour221Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour222Tok(), ColourModule.CreateColourLightGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour251Tok(), ColourModule.CreateColourBrown());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour302Tok(), ColourModule.CreateColourStoned());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour342Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour346Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour397Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour640Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour702Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour703Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour740Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour744Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour747Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour750Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour768Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour901Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour908Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour919Tok(), ColourModule.CreateColourSkyBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour920Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour927Tok(), ColourModule.CreateColourNavy());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour997Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorTrendSportschuheGmbH(), VendorNoColourLabels.GetVendorColour998Tok(), ColourModule.CreateColourSkyBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForHerrenhemdGmbHCoKG() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoColourLabels.GetVendorColour000Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoColourLabels.GetVendorColour001Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoColourLabels.GetVendorColour002Tok(), '');
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForStilvollModeGmbH() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour70001_WSTok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour70001_GETok(), ColourModule.CreateColourOlive());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour70001_BLTok(), ColourModule.CreateColourPeaGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour70001_GE_HETok(), ColourModule.CreateColourPeaGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColourK23567Tok(), ColourModule.CreateColourPeaGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColourK1254Tok(), ColourModule.CreateColourOlive());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColourK8147Tok(), ColourModule.CreateColourOlive());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColourK5621Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColourK4444Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour70001Tok(), ColourModule.CreateColourBeige());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStilvollModeGmbH(), VendorNoColourLabels.GetVendorColour0815_6Tok(), ColourModule.CreateColourBeige());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForGlanzUndGlamourAG() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourWS_HellLbl(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourGE_NormalLbl(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourTest3Lbl(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourTEST5Tok(), ColourModule.CreateColourWhite());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourTEST6Tok(), ColourModule.CreateColourGreen());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColour009Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourBL_DUNKELTok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourROSATok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourNEW_SILVERTok(), ColourModule.CreateColourLilac());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColourGE_NormalLbl(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoColourLabels.GetVendorColour4711Tok(), ColourModule.CreateColourGray());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForHempelSportschuheGMBH() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHempelSportschuheGmbH(), VendorNoColourLabels.GetVendorColour0920Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHempelSportschuheGmbH(), VendorNoColourLabels.GetVendorColour6221Tok(), ColourModule.CreateColourWhite());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorHempelSportschuheGmbH(), VendorNoColourLabels.GetVendorColour6905Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForStyleSocksDOO() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStyleSocksDOO(), VendorNoColourLabels.GetVendorColourX49Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorStyleSocksDOO(), VendorNoColourLabels.GetVendorColourX46Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForAlpinesSPA() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorAlpinesSPA(), VendorNoColourLabels.GetVendorColour72Tok(), ColourModule.CreateColourRed());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorAlpinesSPA(), VendorNoColourLabels.GetVendorColour10Tok(), ColourModule.CreateColourBlue());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;

    procedure CreateVendorColoursForFashionTextileAG() Result: Dictionary of [Code[20], List of [Code[35]]]
    var
        VendorColourList: List of [Code[35]];
    begin
        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionTextileAG(), VendorNoColourLabels.GetVendorColour001Tok(), ColourModule.CreateColourBlack());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Clear(BETFNVendorColourGlobal);
        CreateVendorColour(BETFNVendorColourGlobal, VendorModule.CreateVendorFashionTextileAG(), VendorNoColourLabels.GetVendorColour002Tok(), ColourModule.CreateColourWhite());
        VendorColourList.Add(BETFNVendorColourGlobal."Vendor Colour Code");

        Result.Add(BETFNVendorColourGlobal."Vendor No.", VendorColourList);
    end;
}