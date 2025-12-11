namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240893 "Create Vendor Colour Assign"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Vendor Colours Assigned" = RIMD;

    var
        BETFNVendorColoursAssignedGlobal: Record "BET FN Vendor Colours Assigned";
        ItemModule: Codeunit "Create Fashion Item";
        ColourModule: Codeunit "Create Colour";
        VendorModule: Codeunit "Create Vendor";
        VendorColourModule: Codeunit "FD Create Vendor Colour";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateVendorColoursAssignedToStilvollModeGmbH();
        CreateVendorColoursAssignedToVendorGlanzUndGlamourAG();
        CreateVendorColoursAssignedToVendorFashionEmpireGmbH();
        CreateVendorColoursAssignedToVendorTrendSportschuheGmbH();
        CreateVendorColourAssignedToVendorHempelSportschuheGmbH();
        CreateVendorColourAssignedToVendorStyleSocksDOO();
        CreateVendorColourAssignedToVendorAlpinesSPA();
        CreateVendorColourAssignedToVendorFashionTextileAG();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateVendorColoursAssignedToStilvollModeGmbH()
    var
        VendorColourList: List of [Code[35]];

    begin
        VendorColourModule.CreateVendorColoursForStilvollModeGmbH().Get(VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(2));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourBlack(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(3));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemBlousePeggyNebula(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(4));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtZenith5(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(5));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(6));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtSummerZenith(), ColourModule.CreateColourRed(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(7));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), ColourModule.CreateColourBlack(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(8));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), ColourModule.CreateColourOlive(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(9));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtWinterZenith(), ColourModule.CreateColourLilac(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(10));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemTShirtJiveNebula(), ColourModule.CreateColourPeaGreen(), VendorModule.CreateVendorStilvollModeGmbH(), VendorColourList.Get(11));
    end;

    procedure CreateVendorColoursAssignedToVendorGlanzUndGlamourAG()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForGlanzUndGlamourAG().Get(VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(2));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourBeige(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(3));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourPeaGreen(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(4));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourGreen(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(5));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourRed(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(6));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourBlack(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(7));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourPink(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(8));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemSkirtPeggNebula(), ColourModule.CreateColourSilver(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(9));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemPantRhapsody(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(10));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemTShirtJiveNebula(), ColourModule.CreateColourPeaGreen(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorColourList.Get(11));
    end;

    procedure CreateVendorColoursAssignedToVendorFashionEmpireGmbH()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForFashionEmpireGmbH().Get(VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), ColourModule.CreateColourRed(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), ColourModule.CreateColourSkyBlue(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList.Get(2));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), ColourModule.CreateColourOlive(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList.Get(3));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemJeansVivid(), ColourModule.CreateColourDarkStoned(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList.Get(4));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemShirtDrapes(), ColourModule.CreateColourGray(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorColourList.Get(5));
    end;

    procedure CreateVendorColoursAssignedToVendorTrendSportschuheGmbH()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForTrendSportschuheGmbH().Get(VendorModule.CreateVendorTrendSportschuheGmbH(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemHikingBootsWsCrimson(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorTrendSportschuheGmbH(), VendorColourList.Get(1));
    end;

    procedure CreateVendorColourAssignedToVendorHempelSportschuheGmbH()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForHempelSportschuheGMBH().Get(VendorModule.CreateVendorHempelSportschuheGmbH(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), ColourModule.CreateWithoutColourInformation(), VendorModule.CreateVendorHempelSportschuheGmbH(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorHempelSportschuheGmbH(), VendorColourList.Get(2));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemHikingBootCrimson(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorHempelSportschuheGmbH(), VendorColourList.Get(3));
    end;

    procedure CreateVendorColourAssignedToVendorStyleSocksDOO()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForStyleSocksDOO().Get(VendorModule.CreateVendorStyleSocksDOO(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), ColourModule.CreateColourGreen(), VendorModule.CreateVendorStyleSocksDOO(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), ColourModule.CreateColourGray(), VendorModule.CreateVendorStyleSocksDOO(), VendorColourList.Get(2));
    end;

    procedure CreateVendorColourAssignedToVendorAlpinesSPA()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForAlpinesSPA().Get(VendorModule.CreateVendorAlpinesSPA(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemCertifiedFleeceStyle(), ColourModule.CreateColourBlue(), VendorModule.CreateVendorAlpinesSPA(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemCertifiedFleeceStyle(), ColourModule.CreateColourBlack(), VendorModule.CreateVendorAlpinesSPA(), VendorColourList.Get(2));
    end;

    procedure CreateVendorColourAssignedToVendorFashionTextileAG()
    var
        VendorColourList: List of [Code[35]];
    begin
        VendorColourModule.CreateVendorColoursForFashionTextileAG().Get(VendorModule.CreateVendorFashionTextileAG(), VendorColourList);

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemNitroTeamEnchant(), ColourModule.CreateColourWhite(), VendorModule.CreateVendorFashionTextileAG(), VendorColourList.Get(1));

        Clear(BETFNVendorColoursAssignedGlobal);
        CreateVendorColourAssigned(BETFNVendorColoursAssignedGlobal, ItemModule.CreateItemNitroTeamEnchant(), ColourModule.CreateColourYellow(), VendorModule.CreateVendorFashionTextileAG(), VendorColourList.Get(2));
    end;

    local procedure CreateVendorColourAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; ItemNo: Code[20]; ColourCode: Code[35]; VendorNo: Code[20]; VendorColourCode: Code[35])
    begin
        if BETFNVendorColoursAssigned.Get(ItemNo, ColourCode, VendorNo, VendorColourCode) then
            exit;
        BETFNVendorColoursAssigned.Init();
        BETFNVendorColoursAssigned.Validate("Item No.", ItemNo);
        BETFNVendorColoursAssigned.Validate("Colour Code", ColourCode);
        BETFNVendorColoursAssigned.Validate("Vendor No.", VendorNo);
        BETFNVendorColoursAssigned.Validate("Vendor Colour Code", VendorColourCode);
        BETFNVendorColoursAssigned.Insert(true);
    end;
}