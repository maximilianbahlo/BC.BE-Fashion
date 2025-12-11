namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;
codeunit 5240970 "Create SizeRuns Assigned"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Size Runs Assigned" = RI,
        tabledata "BET FN Sizes Assigned" = rimd,
        tabledata Item = rimd;

    var
        BETFNSizeRunsAssignedGlobal: Record "BET FN Size Runs Assigned";
        SizeRunModule: Codeunit "Create Size Run";
        ItemModule: Codeunit "Create Fashion Item";


    trigger OnRun()
    begin
        // CreateSizeRunsAssigned Aufurfe in Fashion Item
    end;


    local procedure CreateSizeRunAssigned(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    "Size Run": Code[10];
    "Item No.": Code[20];
    "Size Run Group Sequence": Integer)
    begin
        if BETFNSizeRunsAssigned.Get("Size Run", "Item No.") then
            exit;

        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned.Validate("Item No.", "Item No.");
        BETFNSizeRunsAssigned.Validate("Size Run", "Size Run");
        BETFNSizeRunsAssigned.Validate("Size Run Group Sequence", "Size Run Group Sequence");
        BETFNSizeRunsAssigned.Insert(true);
    end;

    procedure CreateSizeRunCupAAssignedtoBodyZest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), ItemModule.CreateItemBodyZest(), 0);
        exit(BETFNSizeRunsAssignedGlobal);
    end;

    procedure CreateSizeRunCupAAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupBAssignedtoBodyZest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), ItemModule.CreateItemBodyZest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupBAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;


    procedure CreateSizeRunCupCAssignedtoBodyZest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), ItemModule.CreateItemBodyZest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupCAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupDAssignedtoBodyZest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), ItemModule.CreateItemBodyZest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupDAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupEAssignedtoBodyZest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), ItemModule.CreateItemBodyZest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupEAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupFAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupGAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunCupHAssignedtoCupBraPetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), ItemModule.CreateItemCupBraPetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantSlimRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantsSlimRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantPerfectSlimQuasar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantPerfectSlimQuasar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoJeggingsSlimFitEnigma(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJeggingsSlimFitEnigma(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtSapporoCrest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSapporoCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtAlinaMirage(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtAlinaMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtPeggNebula(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtPeggNebula(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtPetraZenith(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtPetraZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoBlousePeggyNebula(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlousePeggyNebula(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantQuasar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantQuasar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoCarolinePulse(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemCarolinePulse(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantPosh(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantPosh(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoJeansPantheon(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJeansPantheon(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoCarolineStretchJeansPulse(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemCarolineStretchJeansPulse(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantBrendaPulse(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantBrendaPulse(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoShortsBermudaCapriDream(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemShortsBermudaCapriDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPulloverZenaCouture(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPulloverZenaCouture(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPulloverTurinApparel(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPulloverTurinApparel(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoShirtZenith(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemShirtZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoLongtopRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemLongtopRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoVestRadiant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemVestRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoVestKopenhagenCrest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemVestKopenhagenCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoJacketNoir(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJacketNoir(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoBlazerVortex(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlazerVortex(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoBlazerPeggyEpic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlazerPeggyEpic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoJacketFurEdgeOdyssey(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJacketFurEdgeOdyssey(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoIndoorBlazerPanache(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemIndoorBlazerPanache(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoBlazerSignoraStitch(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlazerSignoraStitch(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoDressWithoutSleevesObsidian(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemDressWithoutSleevesObsidian(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoDressWhimsy(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemDressWhimsy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoCostumeRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemCostumeRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoCostumeEpic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemCostumeEpic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSetPeggyNebula(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSetPeggyNebula(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoCostumeEleganceMirage(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemCostumeEleganceMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoWomensCoatEmber(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemWomensCoatEmber(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSwimsuitOutdoor(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSwimsuitOutdoor(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoWomensShoesEleganceMirage(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemWomensShoesEleganceMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem314279(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000000(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlouseZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSpringZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSpringZenith2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000004(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSpringLIFOZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000005(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSpringStandardZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000007(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlouseZenith2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000008(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlouseZenith3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000010(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000011(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000012(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemHatStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000013(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemTopZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000014(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000015(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000037(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000038(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith4(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000039(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000041(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantsSpringZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000042(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith5(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000043(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlouseZenith4(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000046(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtCraze(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000049(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith6(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000051(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlouseAutumnZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000052(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkaterSweatZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000053(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSweaterlZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000054(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000055(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemShirtSummerZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000059(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemShirtWinterZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000072(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000073(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtCraze3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000074(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000076(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemChesterPulloverZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000077(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtPulse(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000078(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPulloverLogoFrontZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000100(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemTopDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000121(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemTShirtZenith2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000122(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemTShirtZenith3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem5000147(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemEPTestMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70069(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSusiInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70075(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantNoir(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70080(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantsWinterDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70083(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith8(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70084(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith9(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70085(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith10(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70086(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith11(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70087(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith12(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70088(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith13(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70089(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtDrapes2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem700891(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtZenith14(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoItem70090(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtDrapes3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDG2AssignedtoItem0015018(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), ItemModule.CreateItemPantsSlimRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDSDAssignedtoItem1418559006(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), ItemModule.CreateItemPumpsStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDSEAssignedtoItem5000067(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), ItemModule.CreateItemHikingBootsWsCrimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoItem1210001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemClothSarahRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoItem142502(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemNecktieSlimMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoItem2300006(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemTieScarf(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoItem70074(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemClothTestRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem142002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitSimonZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem142004(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitFlintZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2020045(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtKouture(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030047(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantCipher(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030048(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemFivePocketPantZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030049(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemDungareesEcho(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030050(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemDunagreesMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030051(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCargoBermudaInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2030052(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2050303(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemWorkJacketMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2050304(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemWorkJacketMosaic2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2060058(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPulloverEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2100302(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemVestOutdoor(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2110410(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemWildbockJankerNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2110411(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemSaccoJankerWhimsy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2110412(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemTegernseerHeTrachtenJacketEmber(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2120040(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemElegantStripedSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2120090(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemClassicSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2120093(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2140002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCoatTheoDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem2140011(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCoatKurtDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000009(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtModernFitKentMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000036(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000098(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtMytikas2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000099(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtMytikas3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000129(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantZenith2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoItem5000130(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantZenith3(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSAssignedtoItem2010010(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), ItemModule.CreateItemTreckingShoeRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSAssignedtoItem2220000(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), ItemModule.CreateItemHandShoeParisSynergy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSDAssignedtoItem142015(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), ItemModule.CreateItemBlackLeatherShoeCrystal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemFootballShoeRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010010(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemTreckingShoeRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010020(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemShoeBerndRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010021(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemTwitchUnisexChroma(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010023(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemCowboybootChroma(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem2010024(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemLeisureShoeNectar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem5000068(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemHikingBootCrimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoItem5000069(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem142002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemMensSuitSimonZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem142004(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemMensSuitFlintZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2030048(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemFivePocketPantZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2030050(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemDunagreesMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2040229(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemFivePocketBermudaInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2050303(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemWorkJacketMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2090001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemBlousonRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2110410(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemWildbockJankerNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoItem2120090(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemClassicSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunIGAssignedtoItem1190011(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), ItemModule.CreateItemWalkiePetal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKG1AssignedtoItem2030048(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), ItemModule.CreateItemFivePocketPantZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSAssignedtoItemMenRugbySocksVelour() Result: List of [Code[20]]
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), ItemModule.CreateItemMenRugbySocksVelour(), 0);

        Result.Add(BETFNSizeRunsAssignedGlobal."Size Run");
        Result.Add(BETFNSizeRunsAssignedGlobal."Item No.");
    end;

    procedure CreateSizeRunKSTAssignedtoItemMenRugbySocksVelour() Result: List of [Code[20]]
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemMenRugbySocksVelour(), 0);

        Result.Add(BETFNSizeRunsAssignedGlobal."Size Run");
        Result.Add(BETFNSizeRunsAssignedGlobal."Item No.");
    end;

    procedure CreateSizeRunKSTAssignedtoItem144003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSoftSocksNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem144004(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSportQuarterNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem144005(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSportQuarter3PairNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem144006(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSportSocksNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem5000095(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemFlyAndCare40Vervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem5000096(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemCountryClubVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoItem5000097(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem141508(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtPatternedMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem141509(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem141510(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtPatternedRetroMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem141511(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtStretchMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem141512(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtFinePatternMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem142006(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtElvioZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem142007(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem142503(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtShirtMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem143003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtFinePatternParenMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem143004(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtBlueCollarMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoItem143005(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtSuperSlimMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL28AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL29AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL30AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL30AssignedtoItem302405(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL31AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL32AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL32AssignedtoItem302405(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040020(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemJeansVivid(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040223(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeNevadalVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040224(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeePhoenixVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040225(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeBrooklynVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040226(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeArizonaVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040020(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemJeansVivid(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040223(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeNevadalVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040224(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeePhoenixVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040225(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeBrooklynVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040226(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeArizonaVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL38AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL40AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL42AssignedtoItem2040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthsLblAssignedtoItem5000087(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemZipperBandElastic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem142014(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPocketSquareEon(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000083(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemOuterFabricD51963Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000084(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn30Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000085(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn50Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000086(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn75Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000088(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemSizelabelDetail(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000089(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemCareLabel(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000090(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemHangtag(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000102(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemOuterFabric67130Cerulean(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000103(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemIronOnFleeceG813(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000104(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemNetLiningForBags(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoItem5000105(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemKragenfleece(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoItem0015018(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemPantsSlimRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoItem1010061(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemSkirtAlinaMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoItem5000003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRGAssignedtoItem1230200(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), ItemModule.CreateItemStableSilverRingElysium(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRGAssignedtoItem1230941(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), ItemModule.CreateItemRingDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRvMidAssignedtoItem5000107(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), ItemModule.CreateItemZipperCenterConicGrip(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunSONAssignedtoItem5000094(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), ItemModule.CreateItemSatinLook20Vervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunSPORTLblAssignedtoItem5000071(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), ItemModule.CreateItemNitroTeamEnchant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1020096(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlousePeruVerve(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1030077(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPantPosh(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1040228(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemJeansZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1070102(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateSweatshirtVortex(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1080001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtBasicRaiment(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1080002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtShirtNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1080208(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtShirtRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1080209(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtLotOpal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1180001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSwimsuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1220027(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBagRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem142003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverDidrickZeohyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem142005(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemCardiganDwayneZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem142008(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlouseCarmenHarmonic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem1715000102(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemDressMerleMystique(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem2050306(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemVentyJacketTrendy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem2060058(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem2070101(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSweatshirtEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem2080220(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem3000001(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiJacketNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem3000002(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiPantNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem3000003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiKombiNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000003(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000012(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemHatStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000047(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverAutumnZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000048(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtShirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000060(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtDenserPosh(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000063(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtJiveNebula(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000064(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemShirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000070(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemCertifiedFleeceStyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000075(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemHatZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000093(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemFrehUpVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000101(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemRunnersJacketMen(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000142(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtZenith5(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000143(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtZenith6(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000149(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTestDurchschnittNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000156(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPantsPaninoRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000168(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTestTshirtZenith(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem5000172(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtWithPrint(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem500140(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtZenith7(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70076(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverWinterDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70077(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverSnowDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70078(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70079(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverDrapes2(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70081(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateSweatshirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoItem70082(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlouseThreads(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTShirtClassicLbl(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtClassic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunZIPPERLblAssignedtoItem5000091(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), ItemModule.CreateItemZipperCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

}