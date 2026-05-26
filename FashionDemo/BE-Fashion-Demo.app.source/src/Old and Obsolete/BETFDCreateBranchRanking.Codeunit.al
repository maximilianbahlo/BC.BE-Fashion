#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247

codeunit 5594481 "BET FD Create Branch Ranking"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateBranchRankings();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo branch rankings
    /// </summary>
    /// <param name="BETFNBranchRanking"></param>
    /// <param name="BranchRankingCode"></param>
    /// <param name="Desc"></param>
    /// <param name="PurchaserCode"></param>
    local procedure CreateBranchRanking(var BETFNBranchRanking: Record "BET FN Branch Ranking"; BranchRankingCode: Code[10]; Desc: Text[30]; PurchaserCode: Code[20])
    begin
        BETFNBranchRanking.Init();
        BETFNBranchRanking.Code := BranchRankingCode;
        BETFNBranchRanking.Description := Desc;
        BETFNBranchRanking."Purchaser Code" := PurchaserCode;
        // BETFNBranchRanking.Insert();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo branch ranking lines
    /// </summary>
    /// <param name="BETFNBranchRankingLines"></param>
    /// <param name="BranchRankingCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="Ranking"></param>
    /// <param name="CreateDate"></param>
    /// <param name="Sequence"></param>
    local procedure CreateBranchRankingLines(var BETFNBranchRankingLines: Record "BET FN Branch Ranking Lines"; BranchRankingCode: Code[10]; LocationCode: Code[10]; Ranking: Decimal; CreateDate: Date; Sequence: Integer)
    begin
        BETFNBranchRankingLines.Init();
        BETFNBranchRankingLines.Code := BranchRankingCode;
        BETFNBranchRankingLines."Location Code" := LocationCode;
        BETFNBranchRankingLines.Validate(Ranking, Ranking);
        BETFNBranchRankingLines."Creation Date" := CreateDate;
        BETFNBranchRankingLines.Sequence := Sequence;
        // BETFNBranchRankingLines.Insert(true);
    end;

    /// <summary>
    /// Creates fashion branch rankings witn ranking lines
    /// </summary>
    local procedure CreateBranchRankings()
    var
        BETFNBranchRanking: Record "BET FN Branch Ranking";
        BETFNBranchRankingLines: Record "BET FN Branch Ranking Lines";
    begin
        // 1. Branch Ranking  
        Clear(BETFNBranchRanking);
        CreateBranchRanking(BETFNBranchRanking, '122', 'Skirts', 'LG');
        Clear(BETFNBranchRanking);
        CreateBranchRanking(BETFNBranchRanking, '123', 'Pants indiv. Distribution', 'SS');

        // 2. Branch Ranking Lines
        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '122', '101', 3.00, 20181012D, 3);
        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '122', '102', 4.00, 20181012D, 1);
        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '122', '103', 3.00, 20181012D, 2);

        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '123', '101', 3.00, 20151215D, 3);
        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '123', '102', 4.00, 20151215D, 1);
        Clear(BETFNBranchRankingLines);
        CreateBranchRankingLines(BETFNBranchRankingLines, '123', '103', 3.00, 20151215D, 2);
    end;
}