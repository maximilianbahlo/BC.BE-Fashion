namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;
codeunit 5241270 "Create SizeRuns Assigned"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Size Runs Assigned" = ri;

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

    procedure CreateSizeRunDGAssignedtoBlazerStructuredKnitOdysee(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemBlazerStructuredKnitOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtInstyle(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtEthereal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoHatStellar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemHatStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtCraze(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtCraze(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoJoggingSuitXFitRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemJoggingSuitXFitRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtCrest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtPulse(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtPulse(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoTopDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemTopDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoEPTestMirage(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemEPTestMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoSkirtSusiInstyle(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemSkirtSusiInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantNoir(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantNoir(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDGAssignedtoPantsWinterDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), ItemModule.CreateItemPantsWinterDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDG2AssignedtoPantsSlimRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), ItemModule.CreateItemPantsSlimRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDSDAssignedtoPumpsStellar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), ItemModule.CreateItemPumpsStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunDSEAssignedtoHikingBootsWsCrimson(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), ItemModule.CreateItemHikingBootsWsCrimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoClothSarahRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemClothSarahRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoNecktieSlimMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemNecktieSlimMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoTieScarf(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemTieScarf(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunEGAssignedtoClothTestRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemClothTestRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoMensSuitSimonZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitSimonZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoMensSuitFlintZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitFlintZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoShirtKouture(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtKouture(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoPantCipher(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantCipher(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoDungareesEcho(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemDungareesEcho(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoCargoBermudaInstyle(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCargoBermudaInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoWorkJacketMosaic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemWorkJacketMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoPulloverEthereal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPulloverEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoVestOutdoor(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemVestOutdoor(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoWildbockJankerNexus(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemWildbockJankerNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoSaccoJankerWhimsy(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemSaccoJankerWhimsy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoTegernseerHeTrachtenJacketEmber(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemTegernseerHeTrachtenJacketEmber(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoElegantStripedSuitRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemElegantStripedSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoClassicSuitRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemClassicSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoMensSuitEthereal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemMensSuitEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoCoatTheoDream(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCoatTheoDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoCoatKurtDream(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemCoatKurtDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoShirtModernFitKentMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemShirtModernFitKentMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHgAssignedtoPantDream(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), ItemModule.CreateItemPantDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSAssignedtoTreckingShoeRadiant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), ItemModule.CreateItemTreckingShoeRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSAssignedtoHandShoeParisSynergy(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), ItemModule.CreateItemHandShoeParisSynergy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSDAssignedtoBlackLeatherShoeCrystal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), ItemModule.CreateItemBlackLeatherShoeCrystal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoFootballShoeRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemFootballShoeRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoTreckingShoeRadiant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemTreckingShoeRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoShoeBerndRadiant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemShoeBerndRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoTwitchUnisexChroma(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemTwitchUnisexChroma(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoCowboybootChroma(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemCowboybootChroma(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoLeisureShoeNectar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemLeisureShoeNectar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoHikingBootCrimson(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemHikingBootCrimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHSEAssignedtoAllTerrainMerinoIndex4Crimson(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), ItemModule.CreateItemAllTerrainMerinoIndex4Crimson(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoMensSuitSimonZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemMensSuitSimonZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoMensSuitFlintZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemMensSuitFlintZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoFivePocketBermudaInstyle(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemFivePocketBermudaInstyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoWorkJacketMosaic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemWorkJacketMosaic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoBlousonRadiant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemBlousonRadiant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoWildbockJankerNexus(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemWildbockJankerNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunHZAssignedtoClassicSuitRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), ItemModule.CreateItemClassicSuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunIGAssignedtoWalkiePetal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), ItemModule.CreateItemWalkiePetal(), 0);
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

    procedure CreateSizeRunKSTAssignedtoSoftSocksNova(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSoftSocksNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoSportQuarterNova(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSportQuarterNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoSportSocksNova(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemSportSocksNova(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoFlyAndCare40Vervo(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemFlyAndCare40Vervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoCountryClubVervo(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemCountryClubVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKSTAssignedtoFinestCottonMerinoWoolVervo(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), ItemModule.CreateItemFinestCottonMerinoWoolVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtPatternedMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtPatternedMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtPatternedRetroMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtPatternedRetroMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtStretchMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtStretchMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtFinePatternMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtFinePatternMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtElvioZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtElvioZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtBlackLineBusinessZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtBlackLineBusinessZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtFinePatternParenMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtFinePatternParenMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtBlueCollarMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtBlueCollarMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunKWAssignedtoShirtSuperSlimMytikas(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), ItemModule.CreateItemShirtSuperSlimMytikas(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL28AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL29AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL30AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL30AssignedtoSlimFitJeansOrlandoOdysee(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL31AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL32AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL32AssignedtoSlimFitJeansOrlandoOdysee(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), ItemModule.CreateItemSlimFitJeansOrlandoOdysee(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoJeansVivid(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemJeansVivid(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoLeeNevadalVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeNevadalVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoLeePhoenixVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeePhoenixVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoLeeBrooklynVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeBrooklynVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoLeeArizonaVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeArizonaVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL34AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoJeansVivid(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemJeansVivid(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoLeeNevadalVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeNevadalVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoLeePhoenixVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeePhoenixVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoLeeBrooklynVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeBrooklynVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoLeeArizonaVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeArizonaVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL36AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL38AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL40AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunL42AssignedtoLeeDallasVanguard(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), ItemModule.CreateItemLeeDallasVanguard(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthsLblAssignedtoZipperBandElastic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemZipperBandElastic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoPocketSquareEon(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPocketSquareEon(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoOuterFabricD51963Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemOuterFabricD51963Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoPremiumYarn30Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn30Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoPremiumYarn50Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn50Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoPremiumYarn75Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemPremiumYarn75Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoSizelabelDetail(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemSizelabelDetail(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoCareLabel(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemCareLabel(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoHangtag(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemHangtag(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoOuterFabric67130Cerulean(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemOuterFabric67130Cerulean(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoIronOnFleeceG813(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemIronOnFleeceG813(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoNetLiningForBags(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemNetLiningForBags(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunNSAssignedtoKragenfleece(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), ItemModule.CreateItemKragenfleece(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoPantsSlimRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemPantsSlimRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoSkirtAlinaMirage(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemSkirtAlinaMirage(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOV20SIZESAssignedtoSkirtRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRGAssignedtoStableSilverRingElysium(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), ItemModule.CreateItemStableSilverRingElysium(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRGAssignedtoRingDream(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), ItemModule.CreateItemRingDream(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunRvMidAssignedtoZipperCenterConicGrip(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), ItemModule.CreateItemZipperCenterConicGrip(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunSONAssignedtoSatinLook20Vervo(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), ItemModule.CreateItemSatinLook20Vervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunSPORTLblAssignedtoNitroTeamEnchant(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), ItemModule.CreateItemNitroTeamEnchant(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoBlousePeruVerve(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlousePeruVerve(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoBlouseBoliviaVerve(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlouseBoliviaVerve(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPantPosh(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPantPosh(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSweatshirtVortex(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateSweatshirtVortex(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTshirtBasicRaiment(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtBasicRaiment(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTshirtShirtRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtShirtRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTshirtLotOpal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtLotOpal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSwimsuitRift(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSwimsuitRift(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoBagRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBagRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPulloverDidrickZeohyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverDidrickZeohyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoCardiganDwayneZephyr(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemCardiganDwayneZephyr(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoBlouseCarmenHarmonic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemBlouseCarmenHarmonic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoDressMerleMystique(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemDressMerleMystique(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoVentyJacketTrendy(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemVentyJacketTrendy(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPulloverEthereal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSweatshirtEthereal(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSweatshirtEthereal(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTShirtRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSkiJacketNouveau(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiJacketNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSkiPantNouveau(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiPantNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSkiKombiNouveau(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkiKombiNouveau(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSkirtRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemSkirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoHatStellar(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemHatStellar(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTshirtShirtRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtShirtRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTShirtDenserPosh(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtDenserPosh(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTShirtJiveNebula(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTShirtJiveNebula(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoShirtDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemShirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoCertifiedFleeceStyle(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemCertifiedFleeceStyle(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoFrehUpVervo(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemFrehUpVervo(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoRunnersJacketMen(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemRunnersJacketMen(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTestDurchschnittNexus(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTestDurchschnittNexus(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPantsPaninoRhapsody(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPantsPaninoRhapsody(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoTshirtWithPrint(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemTshirtWithPrint(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPulloverWinterDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverWinterDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPulloverSnowDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverSnowDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoPulloverDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateItemPulloverDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoSweatshirtDrapes(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), ItemModule.CreateSweatshirtDrapes(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunUSAssignedtoBlouseThreads(): Record "BET FN Size Runs Assigned"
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

    procedure CreateSizeRunZIPPERLblAssignedtoZipperCrest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), ItemModule.CreateItemZipperCrest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoPremiumYarn30Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemPremiumYarn30Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoPremiumYarn50Crest(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemPremiumYarn50Crest(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoZipperBandElastic(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemZipperBandElastic(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOneSizeAssignedtoSizelabelDetail(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemSizelabelDetail(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOneSizeAssignedtoCareLabel(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemCareLabel(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOneSizeAssignedtoHangtag(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemHangtag(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoOuterFabric67130Cerulean(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemOuterFabric67130Cerulean(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoIronOnFleeceG813(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemIronOnFleeceG813(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoNetLiningForBags(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemNetLiningForBags(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunLengthAssignedtoKragenfleece(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), ItemModule.CreateItemKragenfleece(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunOneSizeAssignedtoMetalButton(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), ItemModule.CreateItemMetalButton(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

    procedure CreateSizeRunZipperAssignedtoZipperCenterConicGrip(): Record "BET FN Size Runs Assigned"
    begin
        Clear(BETFNSizeRunsAssignedGlobal);
        CreateSizeRunAssigned(BETFNSizeRunsAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), ItemModule.CreateItemZipperCenterConicGrip(), 0);
        exit(BETFNSizeRunsAssignedGlobal)
    end;

}
