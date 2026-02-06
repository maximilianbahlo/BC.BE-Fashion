namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240969 "Create Sizes Assigned"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Sizes Assigned" = rimd,
        tabledata "BET FN Sizes Total" = rimd;

    var
        BETFNSizesAssignedGlobal: Record "BET FN Sizes Assigned";
        SizeModule: Codeunit "Create Size";
        SizeRunModule: Codeunit "Create Size Run";



    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // CreateSizesAssigned();
        AssignSizesToCupA();
        AssignSizesToCupB();
        AssignSizestoCupC();
        AssignSizestoCupD();
        AssignSizesToCupE();
        AssignSizestoCupF();
        AssignSizestoCupG();
        AssignSizestoCupH();
        AssignSizestoDG();
        AssignSizestoDG2();
        AssignSizestoDSD();
        AssignSizestoDSE();
        AssignSizestoEG();
        AssignSizestoGÜ();
        AssignSizestoHgTok();
        AssignSizestoHs();
        AssignSizestoHSD();
        AssignSizestoHSE();
        AssignSizestoIG();
        AssignSizestoChain();
        AssignSizestoKG1();
        AssignSizestoKG2();
        AssignSizestoKG4();
        AssignSizestoKS();
        AssignSizestoKST();
        AssignSizestoKW();
        AssignSizestoL28();
        AssignSizestoL30();
        AssignSizestoL31();
        AssignSizestoL32();
        AssignSizestoL34();
        AssignSizestoL36();
        AssignSizestoL38();
        AssignSizestoL40();
        AssignSizestoL42();
        AssignSizetoLengths();
        AssignSizestoNs();
        AssignSizestoOv20Sizes();
        AssignSizestoRg();
        AssignSizestoRvMid();
        AssignSizestoSod();
        AssignSizestoSOE();
        AssignSizestoSOK();
        AssignSizestoSon();
        AssignSizestoSport();
        AssignSizestoTube();
        AssignSizestoUS();
        AssignSizetoZipper();
        AssignSizestoHZ();
        AssignSizestoHÜ();
        AssignSizestoKG3();
        AssignSizestoL29();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    local procedure AssignSizesToCupA() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeA(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    local procedure AssignSizesToCupB() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeB(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoCupC() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeC(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoCupD() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeD(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizesToCupE() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeE(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoCupF() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeF(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoCupG() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeG(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoCupH() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCupsizeH(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoDG() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;

    procedure AssignSizestoDG2() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize17(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize18(), 20);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize19(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize20(), 40);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize21(), 50);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize22(), 60);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize23(), 70);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomens(), SizeModule.CreateSize24(), 80);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoDSD() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize36(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize365Dec(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize37(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize375Dec(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize38(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize385Dec(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize39(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize395Dec(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize40(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize405Dec(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize41(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize415Dec(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesEu36to42(), SizeModule.CreateSize42(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoDSE() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize3(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize35Dec(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize4(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize45Dec(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize5(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize55Dec(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize6(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize65Dec(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize7(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize75Dec(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize8(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize85Dec(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunWomensShoesUk3to8(), SizeModule.CreateSize9(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoEG() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoGÜ() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize65(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize70(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize75(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize80(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize85(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize90(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize95(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize100(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize105(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize110(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize115(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize120(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize125(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGÜ(), SizeModule.CreateSize130(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHgTok() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize44(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize46(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize48(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize50(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize52(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize54(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize56(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize58(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize60(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize62(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize64(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensSize44to66(), SizeModule.CreateSize66(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHs() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize6(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize65Dec(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize7(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize75Dec(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize8(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize85Dec(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize9(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize95Dec(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize10(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize105Dec(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize11(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize115Dec(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize12(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize125Dec(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunGloves6to13(), SizeModule.CreateSize13(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHSE() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize6(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize65Dec(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize7(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize75Dec(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize8(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize85Dec(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize9(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize95Dec(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize10(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize105Dec(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize11(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize115Dec(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize12(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize125Dec(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesUk6to13(), SizeModule.CreateSize13(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHSD() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize39(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize40(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize41(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize42(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize43(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize44(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize45(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize46(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensShoesEu39to47(), SizeModule.CreateSize47(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHÜ() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize50(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize51(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize52(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize53(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize54(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize55(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize56(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize57(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize58(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize59(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize60(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize61(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateHÜSizeRun(), SizeModule.CreateSize62(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoHZ() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize90(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize94(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize98(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize102(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize106(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize110(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize114(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize24(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize25(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize26(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize27(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize28(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize29(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize30(), 16);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMensInter90to114(), SizeModule.CreateSize31(), 17);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoIG() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize26(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize27(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize28(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize29(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize30(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize31(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize32(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize33(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize34(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize35(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize36(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize38(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize40(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize42(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunInch26to44(), SizeModule.CreateSize44(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoChain() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize19(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize21(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize25(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize30(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize35(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize40(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize41(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize42(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize45(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChain(), SizeModule.CreateSize50(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKG1() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize86(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize92(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize98(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize104(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize110(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize116(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize122(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize128(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize134(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize140(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize146(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize152(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize158(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize164(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize170(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensSize86to176(), SizeModule.CreateSize176(), 16);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKG2() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize1(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize2(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize3(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize4(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize5(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize6(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize7(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize8(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize9(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize10(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize11(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize12(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG2(), SizeModule.CreateSize13(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKG3() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize50(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize55(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize60(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize65(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize70(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize75(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize80(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize85(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKG3(), SizeModule.CreateSize90(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKG4() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensDs(), SizeModule.CreateSize98_104(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensDs(), SizeModule.CreateSize110_116(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensDs(), SizeModule.CreateSize122_128(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensDs(), SizeModule.CreateSize134_140(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensDs(), SizeModule.CreateSize146_152(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKS() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize23(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize24(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize25(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize26(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize27(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize28(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize29(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize30(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize31(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize32(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize33(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize34(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunChildrensShoes23to35(), SizeModule.CreateSize35(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKST() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize35_38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize39_42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunKneeSocks(), SizeModule.CreateSize43_46(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoKW() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize36(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize37(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize38(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize39(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize40(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize41(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize42(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize43(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize44(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize45(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCollarWidthMensShirt(), SizeModule.CreateSize46(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL28() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength28(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL29() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength29(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL30() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength30(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL31() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength31(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL32() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength32(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL34() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength34(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL36() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength36(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL38() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength38(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL40() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength40(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoL42() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW28(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW30(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW32(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW34(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW36(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunJeansLength42(), SizeModule.CreateSizeW42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizetoLengths() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize10(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize12(), 20);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize14(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize16(), 40);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize18(), 50);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize20(), 60);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize22(), 70);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize24(), 80);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize26(), 90);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoNs(): Record "BET FN Sizes Assigned"
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunNoSizeSmall(), SizeModule.CreateNoSize(), 0);

        exit(BETFNSizesAssignedGlobal);
    end;


    procedure AssignSizestoRg() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize15(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize16(), 20);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize17Half(), 40);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18(), 50);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize18Half(), 60);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize19(), 70);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize20(), 80);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize21(), 90);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize22(), 100);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunRings15to23(), SizeModule.CreateSize23(), 110);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoRvMid() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), SizeModule.CreateSize64(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), SizeModule.CreateSize66(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), SizeModule.CreateSize68(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunMiddleZipper(), SizeModule.CreateSize70(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoSod() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize36(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize37(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize38(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize39(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize40(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize41(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize42(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize43(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize44(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize45(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize46(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize47(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksEu36to46(), SizeModule.CreateSize48(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoSOE() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSoeSocksUk9to13(), SizeModule.CreateSize9(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSoeSocksUk9to13(), SizeModule.CreateSize10(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSoeSocksUk9to13(), SizeModule.CreateSize11(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSoeSocksUk9to13(), SizeModule.CreateSize12(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSoeSocksUk9to13(), SizeModule.CreateSize13(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoSOK() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSokSocksUk9to13(), SizeModule.CreateSize43_45(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSokSocksUk9to13(), SizeModule.CreateSize45_47(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSokSocksUk9to13(), SizeModule.CreateSize47_49(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSokSocksUk9to13(), SizeModule.CreateSize49_51(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoSon() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize36_38(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize38_40(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize40_42(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize42_44(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize44_46(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize48_50(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSocksNormalSizes(), SizeModule.CreateSize52_54(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoSport() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize152(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize155(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize157(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize159(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize162(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunSkisSnowboards(), SizeModule.CreateSize165(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoTube() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCareProducts100to300ml(), SizeModule.CreateSize100ML(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCareProducts100to300ml(), SizeModule.CreateSize200ML(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCareProducts100to300ml(), SizeModule.CreateSize250ML(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunCareProducts100to300ml(), SizeModule.CreateSize300ML(), 0);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoUS() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXS(), 1);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateL(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateXL(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXL(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXXXL(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizetoZipper() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize10(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize12(), 20);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize14(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize16(), 40);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize18(), 50);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize20(), 60);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize22(), 70);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    procedure AssignSizestoOv20Sizes() Result: List of [Code[10]]
    begin
        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize1(), 2);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize2(), 3);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize3(), 4);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize4(), 5);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize5(), 6);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize6(), 7);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize7(), 8);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize8(), 9);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize9(), 10);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize10(), 11);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize11(), 12);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize12(), 13);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize13(), 14);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize14(), 15);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize15(), 16);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize16(), 17);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize17(), 18);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize18(), 19);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize19(), 20);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize20(), 21);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize21(), 22);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize22(), 23);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize23(), 24);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize24(), 25);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize25(), 26);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize26(), 27);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize27(), 28);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize28(), 29);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize29(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize30(), 30);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize31(), 31);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize32(), 32);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize33(), 33);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize34(), 34);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize35(), 35);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize36(), 36);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize37(), 37);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize38(), 38);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize39(), 39);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");

        Clear(BETFNSizesAssignedGlobal);
        AssignSizeToSizeRun(BETFNSizesAssignedGlobal, SizeRunModule.CreateSizeRunOV20SIZES(), SizeModule.CreateSize40(), 40);
        Result.Add(BETFNSizesAssignedGlobal.Size);
        Result.Add(BETFNSizesAssignedGlobal."Size Run");
    end;



    local procedure AssignSizeToSizeRun(var BETFNSizesAssigned: Record "BET FN Sizes Assigned"; SizeRunCode: Code[10]; SizeCode: Code[10]; Sequence: Integer)
    begin
        if BETFNSizesAssigned.Get(SizeRunCode, SizeCode) then
            exit; // Already exists
        BETFNSizesAssigned.Init();
        BETFNSizesAssigned.Validate("Size Run", SizeRunCode);
        BETFNSizesAssigned.Validate(Size, SizeCode);
        if Sequence <> 0 then
            BETFNSizesAssigned.Validate(Sequence, Sequence);
        BETFNSizesAssigned.Insert(true);
    end;
}