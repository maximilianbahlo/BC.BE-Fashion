namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Foundation.Address;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;

codeunit 5594429 "Create Size Run"
{
    Access = Internal;
    Permissions = tabledata "BET FN Sizes Total" = rimd,
                  tabledata "BET FN Size Run Group" = rimd,
                  tabledata "BET FN Size Runs Total" = rimd,
                  tabledata "BET FN Sizes Assigned" = rimd,
                  tabledata "BET FN Country Size Tranln" = rimd,
                  tabledata "Country/Region" = rimd,
                  tabledata "BET FN Size Runs Assigned" = rimd,
                  tabledata "BET FN Item Category Size Run" = rimd,
                  tabledata Item = rimd;


    var

        BETFNSizeRunGroupGlobal: Record "BET FN Size Run Group";
        BETFNSizeRunsTotalGlobal: Record "BET FN Size Runs Total";
        SizeModule: Codeunit "Inventory Label Sizes";
        SizeRunModule: Codeunit "Inventory Label Size Runs";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // Create Size Runs
        CreateSizeRunCupsizeA();
        CreateSizeRunCupsizeB();
        CreateSizeRunCupsizeC();
        CreateSizeRunCupsizeD();
        CreateSizeRunCupsizeE();
        CreateSizeRunCupsizeF();
        CreateSizeRunCupsizeG();
        CreateSizeRunCupsizeH();
        CreateSizeRunWomensSize34to56();
        CreateSizeRunWomensShoesEu36to42();
        CreateSizeRunWomensShoesUk3to8();
        CreateSizeRunGÜ();
        CreateSizeRunOneSize();
        CreateSizeRunMensSize44to66();
        CreateSizeRunMensShoesEu39to47();
        CreateSizeRunMensShoesUk6to13();
        CreateSizeRunChildrensSize86to176();
        CreateSizeRunKG2();
        CreateSizeRunChildrensDs();
        CreateSizeRunChildrensShoes23to35();
        CreateSizeRunCollarWidthMensShirt();
        CreateSizeRunJeansLength28();
        CreateSizeRunJeansLength29();
        CreateSizeRunJeansLength30();
        CreateSizeRunJeansLength31();
        CreateSizeRunJeansLength32();
        CreateSizeRunJeansLength34();
        CreateSizeRunJeansLength36();
        CreateSizeRunJeansLength38();
        CreateSizeRunJeansLength40();
        CreateSizeRunJeansLength42();
        CreateSizeRunNoSizeSmall();
        CreateSizeRunSocksEu36to46();
        CreateSizeRunSoeSocksUk9to13();
        CreateSizeRunSokSocksUk9to13();
        CreateSizeRunCareProducts100to300ml();
        CreateSizeRunUnisexXxsToXxxl();
        CreateSizeRunWomens();
        CreateSizeRunGloves6to13();
        CreateSizeRunMensInter90to114();
        CreateHÜSizeRun();
        CreateSizeRunInch26to44();
        CreateSizeRunChain();
        CreateSizeRunKneeSocks();
        CreateSizeRunLengthIngredients();
        CreateSizeRunOV20SIZES();
        CreateSizeRunRings15to23();
        CreateSizeRunMiddleZipper();
        CreateSizeRunSocksNormalSizes();
        CreateSizeRunSkisSnowboards();
        CreateSizeRunZipper();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Create Size Run Groups
        CreateSizeRunGroupCupsizes();
        CreateSizeRunGroupWomensSizes();
        CreateSizeRunGroupMensSizes();
        CreateRunGroupInchSizes();
        CreateRunGroupUniSizes();
    end;

    // Create Size Run Groups
    procedure CreateSizeRunGroupCupsizes(): Code[10]
    begin
        Clear(BETFNSizeRunGroupGlobal);
        CreateSizeRunGroup(BETFNSizeRunGroupGlobal, SizeRunModule.GetCupTok(), SizeRunModule.GetCupsizesLbl());
        exit(BETFNSizeRunGroupGlobal.Code);
    end;

    procedure CreateSizeRunGroupWomensSizes(): Code[10]
    begin
        Clear(BETFNSizeRunGroupGlobal);
        CreateSizeRunGroup(BETFNSizeRunGroupGlobal, SizeRunModule.GetDobTok(), SizeModule.GetWomensSizesLbl());
        exit(BETFNSizeRunGroupGlobal.Code);
    end;

    procedure CreateSizeRunGroupMensSizes(): Code[10]
    begin
        Clear(BETFNSizeRunGroupGlobal);
        CreateSizeRunGroup(BETFNSizeRunGroupGlobal, SizeRunModule.GetHakaTok(), SizeModule.GetMensSizesLbl());
        exit(BETFNSizeRunGroupGlobal.Code);
    end;

    procedure CreateRunGroupInchSizes(): Code[10]
    begin
        Clear(BETFNSizeRunGroupGlobal);
        CreateSizeRunGroup(BETFNSizeRunGroupGlobal, SizeModule.GetInchTok(), SizeModule.GetInchSizesLbl());
        exit(BETFNSizeRunGroupGlobal.Code);
    end;

    procedure CreateRunGroupUniSizes(): Code[10]
    begin
        Clear(BETFNSizeRunGroupGlobal);
        CreateSizeRunGroup(BETFNSizeRunGroupGlobal, SizeRunModule.GetUniTok(), SizeModule.GetUniSizesLbl());
        exit(BETFNSizeRunGroupGlobal.Code);
    end;

    // Create Size Runs
    procedure CreateSizeRunCupsizeA(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupATok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeB(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupBTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeC(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupCTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeD(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupDTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeE(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupETok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeF(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupFTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeG(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupGTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCupsizeH(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetCupHTok(), SizeRunModule.GetCupsizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetDgTok(), SizeModule.GetWomensSize34to56Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunWomensShoesEu36to42(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetDsdTok(), SizeModule.GetWomensShoesEu36to42Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunWomensShoesUk3to8(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetDseTok(), SizeModule.GetWomensShoesUk3to8Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunGÜ(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetGÜTok(), '', '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunOneSize(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetEgTok(), SizeModule.GetOneSizeLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHgTok(), SizeModule.GetMensSize44to66Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunMensShoesEu39to47(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHSDTok(), SizeModule.GetMensShoesEu39to47Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunMensShoesUk6to13(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHSETok(), SizeModule.GetMensShoesUk6to13Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunChildrensSize86to176(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKG1Tok(), SizeModule.GetChildrensSize86to176Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunKG2(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKG2Tok(), '', '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunKG3(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKG3Tok(), '', '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunChildrensDs(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKG4Tok(), SizeModule.GetChildrensDsLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunChildrensShoes23to35(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKSTok(), SizeModule.GetChildrensShoes23to35Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCollarWidthMensShirt(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKWTok(), SizeModule.GetCollarWidthMensShirtLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength28(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL28Tok(), SizeModule.GetJeansLength28Lbl(), '', 10);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength29(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL29Tok(), SizeModule.GetJeansLength29Lbl(), '', 20);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength30(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL30Tok(), SizeModule.GetJeansLength30Lbl(), '', 30);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength31(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL31Tok(), SizeModule.GetJeansLength31Lbl(), '', 40);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength32(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL32Tok(), SizeModule.GetJeansLength32Lbl(), '', 50);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength34(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL34Tok(), SizeModule.GetJeansLength34Lbl(), '', 60);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength36(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL36Tok(), SizeModule.GetJeansLength36Lbl(), '', 70);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength38(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL38Tok(), SizeModule.GetJeansLength38Lbl(), '', 80);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength40(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL40Tok(), SizeModule.GetJeansLength40Lbl(), '', 90);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunJeansLength42(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetL42Tok(), SizeModule.GetJeansLength42Lbl(), '', 100);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunNoSizeSmall(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetNSTok(), SizeModule.GetNoSizeSmallLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunSocksEu36to46(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetSodTok(), SizeModule.GetSocksEu36to46Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunSoeSocksUk9to13(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetSoeTok(), SizeModule.GetSocksUk9to13Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunSokSocksUk9to13(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetSokTok(), SizeModule.GetSocksUk9to13Lbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunCareProducts100to300ml(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetTubeTok(), SizeModule.GetCareProducts100to300mlLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetUNISTok(), SizeModule.GetUnisexXxsToXxxlLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunWomens(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetDG2Tok(), SizeModule.GetWomensLbl(), '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunGloves6to13(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHsTok(), SizeModule.GetGloves6to13Lbl(), '', 15);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunMensInter90to114(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHZTok(), SizeModule.GetMensInter90to114Lbl(), '', 15);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateHÜSizeRun(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetHÜTok(), '', '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunInch26to44(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetIGTok(), SizeModule.GetInch26to44Lbl(), '', 15);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunChain(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetChainTok(), '', '', 0);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunKneeSocks(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetKSTTok(), SizeModule.GetKneeSocksLbl(), '', 3);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunLengthIngredients(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetLengthsLbl(), SizeModule.GetLengthIngredientsLbl(), '', 9);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetOV20SIZESTok(), SizeRunModule.GetOV20SIZESTok(), '', 40);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunRings15to23(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetRgTok(), SizeModule.GetRings15to23Lbl(), '', 11);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunMiddleZipper(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetRvMidTok(), SizeModule.GetMiddleZipperLbl(), '', 4);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunSocksNormalSizes(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetSONTok(), SizeModule.GetSocksNormalSizesLbl(), '', 7);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunSkisSnowboards(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetSportLbl(), SizeModule.GetSkisSnowboardsLbl(), '', 6);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;

    procedure CreateSizeRunZipper(): Code[10]
    begin
        Clear(BETFNSizeRunsTotalGlobal);
        CreateSizeRuns(BETFNSizeRunsTotalGlobal, SizeRunModule.GetZipperLbl(), SizeRunModule.GetZipperLbl(), '', 7);
        exit(BETFNSizeRunsTotalGlobal.Code);
    end;


    local procedure CreateSizeRunGroup(var BETFNSizeRunGroup: Record "BET FN Size Run Group"; SizeRunGroupCode: Code[10]; SizeRunGroupDescription: Text[30])
    begin
        if BETFNSizeRunGroup.Get(SizeRunGroupCode) then
            exit;
        BETFNSizeRunGroup.Init();
        BETFNSizeRunGroup.Validate(Code, SizeRunGroupCode);
        BETFNSizeRunGroup.Validate(Description, SizeRunGroupDescription);
        BETFNSizeRunGroup.Insert(true);
    end;

    local procedure CreateSizeRuns(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; SizeRunCode: Code[10]; SizeRunDescription: Text[30]; SizeRunGroup: Code[10]; SizeRunGroupSequence: Integer)
    begin
        if BETFNSizeRunsTotal.Get(SizeRunCode) then
            exit;
        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, SizeRunCode);
        BETFNSizeRunsTotal.Validate(Description, SizeRunDescription);
        BETFNSizeRunsTotal.Validate("Size Run Group", SizeRunGroup);
        if SizeRunGroupSequence <> 0 then
            BETFNSizeRunsTotal.Validate("Size Run Group Sequence", SizeRunGroupSequence);
        BETFNSizeRunsTotal.Insert(true);
    end;
}
