namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240941 "Create Branch Ranking"
{
    Access = Internal;

    Permissions =
        tabledata "BET FN Branch Ranking" = ri,
        tabledata "BET FN Branch Ranking Lines" = ri;

    var
        BETFNBranchRankingGlobal: Record "BET FN Branch Ranking";
        BETFNBranchRankingLinesGlobal: Record "BET FN Branch Ranking Lines";
        SalesPnPurchaserModule: Codeunit "Create Sales Pn/Purch";
        LocationModule: Codeunit "Create Fashion Location";
        PurchaseGenLabels: Codeunit "Purchase General Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin

        //1. Branch Ranking
        CreateBranchRankingForSkirts();
        CreateBranchRankingForPantsIndivDistribution();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //2. Branch Ranking Lines
        CreateBranchRankingLinesForSkirtsInLeipzig();
        CreateBranchRankingLinesForSkirtsInVienna();
        CreateBranchRankingLinesForSkirtsInMunich();
        CreateBranchRankingLinesForPantsIndivDistributionInLeipzig();
        CreateBranchRankingLinesForPantsIndivDistributionInWien();
        CreateBranchRankingLinesForPantsIndivDistributionInMünchen();
    end;

    //1. Branch Ranking
    procedure CreateBranchRankingForSkirts(): Code[20]
    begin
        Clear(BETFNBranchRankingGlobal);
        CreateBranchRanking(BETFNBranchRankingGlobal, PurchaseGenLabels.GetBranchRankingCode122Tok(), PurchaseGenLabels.GetBranchRankingDescSkirtsLbl(), SalesPnPurchaserModule.CreateSalespersonPurchaserLisaGonzalez());
        exit(BETFNBranchRankingGlobal.Code);
    end;

    procedure CreateBranchRankingForPantsIndivDistribution(): Code[20]
    begin
        Clear(BETFNBranchRankingGlobal);
        CreateBranchRanking(BETFNBranchRankingGlobal, PurchaseGenLabels.GetBranchRankingCode123Tok(), PurchaseGenLabels.GetBranchRankingDescPantsIndivDistributionLbl(), SalesPnPurchaserModule.CreateSalespersonPurchaserSamuelSmith());
        exit(BETFNBranchRankingGlobal.Code);
    end;

    //2. Branch Ranking Lines
    procedure CreateBranchRankingLinesForSkirtsInLeipzig(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForSkirts()), LocationModule.CreateLocationLeipzig(), 3.00, 20181012D, 3);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    procedure CreateBranchRankingLinesForSkirtsInVienna(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForSkirts()), LocationModule.CreateLocationVienna(), 4.00, 20181012D, 1);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    procedure CreateBranchRankingLinesForSkirtsInMunich(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForSkirts()), LocationModule.CreateLocationMunich(), 3.00, 20181012D, 2);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    procedure CreateBranchRankingLinesForPantsIndivDistributionInLeipzig(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForPantsIndivDistribution()), LocationModule.CreateLocationLeipzig(), 3.00, 20151215D, 3);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    procedure CreateBranchRankingLinesForPantsIndivDistributionInWien(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForPantsIndivDistribution()), LocationModule.CreateLocationVienna(), 4.00, 20151215D, 1);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    procedure CreateBranchRankingLinesForPantsIndivDistributionInMünchen(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNBranchRankingLinesGlobal);
        CreateBranchRankingLines(BETFNBranchRankingLinesGlobal, Format(CreateBranchRankingForPantsIndivDistribution()), LocationModule.CreateLocationMunich(), 3.00, 20151215D, 2);

        ResultList.Add(BETFNBranchRankingLinesGlobal.Code); //PK1
        ResultList.Add(BETFNBranchRankingLinesGlobal."Location Code"); //PK2
        exit(ResultList);
    end;

    local procedure CreateBranchRanking(var BETFNBranchRanking: Record "BET FN Branch Ranking"; BranchRankingCode: Code[10]; Desc: Text[30]; PurchaserCode: Code[20])
    begin
        if BETFNBranchRanking.Get(BranchRankingCode) then
            exit;
        BETFNBranchRanking.Init();
        BETFNBranchRanking.Validate(Code, BranchRankingCode);
        BETFNBranchRanking.Validate(Description, Desc);
        BETFNBranchRanking.Validate("Purchaser Code", PurchaserCode);
        BETFNBranchRanking.Insert(false);
    end;

    local procedure CreateBranchRankingLines(var BETFNBranchRankingLines: Record "BET FN Branch Ranking Lines"; BranchRankingCode: Code[10]; LocationCode: Code[10]; Ranking: Decimal; CreateDate: Date; Sequence: Integer)
    begin
        if BETFNBranchRankingLines.Get(BranchRankingCode, LocationCode) then
            exit;
        BETFNBranchRankingLines.Init();
        BETFNBranchRankingLines.Validate(Code, BranchRankingCode);
        BETFNBranchRankingLines.Validate("Location Code", LocationCode);
        BETFNBranchRankingLines.Validate(Ranking, Ranking);
        BETFNBranchRankingLines.Validate("Creation Date", CreateDate);
        BETFNBranchRankingLines.Validate(Sequence, Sequence);
        BETFNBranchRankingLines.Insert(true);
    end;
}
