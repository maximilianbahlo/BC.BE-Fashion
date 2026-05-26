#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594474 "BET FD Create Season"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateSeasons();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo seasons
    /// </summary>
    /// <param name="BETFNSeason"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="SeasonDescription"></param>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    /// <param name="SeasonType"></param>
    /// <param name="SeasonToCompare"></param>
    local procedure CreateSeasons(var BETFNSeason: Record "BET FN Season"; SeasonCode: Code[10]; SeasonDescription: Text[30]; StartDate: Date; EndDate: Date; SeasonType: Integer; SeasonToCompare: Code[10])
    begin
        BETFNSeason.Init();
        BETFNSeason.Code := SeasonCode;
        BETFNSeason.Description := SeasonDescription;
        BETFNSeason."Starting Date" := StartDate;
        BETFNSeason."End Date" := EndDate;
        BETFNSeason."Season Type" := SeasonType;
        BETFNSeason."Season To Compare" := SeasonToCompare;
        BETFNSeason.Insert(true);
    end;


    /// <summary>
    /// Creates fashion seasons
    /// </summary>
    local procedure CreateSeasons()
    var
        BETFNSeason: Record "BET FN Season";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '19/0', 'Full year 2019', 20190101D, 20191231D, 0, '');
        CreateSeasons(BETFNSeason, '19/1', 'Spring summer 2019', 20190301D, 20190930D, 1, '');
        CreateSeasons(BETFNSeason, '19/2', 'Autumn winter 2019/2020', 20191001D, 20200229D, 2, '');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '20/0', 'Full year 2020', 20200101D, 20201231D, 0, '19/0');
        CreateSeasons(BETFNSeason, '20/1', 'Spring summer 2020', 20200301D, 20200930D, 1, '19/1');
        CreateSeasons(BETFNSeason, '20/2', 'Autumn winter 2020/2021', 20201001D, 20210228D, 2, '19/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '21/0', 'Full year 2021', 20210101D, 20211231D, 0, '20/0');
        CreateSeasons(BETFNSeason, '21/1', 'Spring summer 2021', 20210301D, 20210930D, 1, '20/1');
        CreateSeasons(BETFNSeason, '21/2', 'Autumn winter 2021/2022', 20211001D, 20220228D, 2, '20/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '22/0', 'Full year 2022', 20220101D, 20221231D, 0, '21/0');
        CreateSeasons(BETFNSeason, '22/1', 'Spring summer 2022', 20220301D, 20220930D, 1, '21/1');
        CreateSeasons(BETFNSeason, '22/2', 'Autumn winter 2022/2023', 20221001D, 20230228D, 2, '21/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '23/0', 'Full year 2023', 20230101D, 20231231D, 0, '22/0');
        CreateSeasons(BETFNSeason, '23/1', 'Spring summer 2023', 20230301D, 20230930D, 1, '22/1');
        CreateSeasons(BETFNSeason, '23/2', 'Autumn winter 2023/2024', 20231001D, 20240229D, 2, '22/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '24/0', 'Full year 2024', 20240101D, 20241231D, 0, '23/0');
        CreateSeasons(BETFNSeason, '24/1', 'Spring summer 2024', 20240301D, 20240930D, 1, '23/1');
        CreateSeasons(BETFNSeason, '24/2', 'Autumn winter 2024/2025', 20241001D, 20250228D, 2, '23/2'); //*
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '25/0', 'Full year 2025', 20250101D, 20251231D, 0, '24/0');
        CreateSeasons(BETFNSeason, '25/1', 'Spring summer 2025', 20250301D, 20250930D, 1, '24/1');
        CreateSeasons(BETFNSeason, '25/2', 'Autumn winter 2025/2026', 20251001D, 20260228D, 2, '24/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '26/0', 'Full year 2026', 20260101D, 20261231D, 0, '25/0');
        CreateSeasons(BETFNSeason, '26/1', 'Spring summer 2026', 20260301D, 20260930D, 1, '25/1');
        CreateSeasons(BETFNSeason, '26/2', 'Autumn winter 2026/2027', 20261001D, 20270228D, 2, '25/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '27/0', 'Full year 2027', 20270101D, 20271231D, 0, '26/0');
        CreateSeasons(BETFNSeason, '27/1', 'Spring summer 2027', 20270301D, 20270930D, 1, '26/1');
        CreateSeasons(BETFNSeason, '27/2', 'Autumn winter 2027/2028', 20271001D, 20280229D, 2, '26/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '28/0', 'Full year 2028', 20280101D, 20281231D, 0, '27/0');
        CreateSeasons(BETFNSeason, '28/1', 'Spring summer 2028', 20280301D, 20280930D, 1, '27/1');
        CreateSeasons(BETFNSeason, '28/2', 'Autumn winter 2028/2029', 20281001D, 20290228D, 2, '27/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '29/0', 'Full year 2029', 20290101D, 20291231D, 0, '28/0');
        CreateSeasons(BETFNSeason, '29/1', 'Spring summer 2029', 20290301D, 20290930D, 1, '28/1');
        CreateSeasons(BETFNSeason, '29/2', 'Autumn winter 2029/2030', 20291001D, 20300228D, 2, '28/2');
        Clear(BETFNSeason);
        CreateSeasons(BETFNSeason, '30/0', 'Full year 2030', 20300101D, 20301231D, 0, '29/0');
        CreateSeasons(BETFNSeason, '30/1', 'Spring summer 2030', 20300301D, 20300930D, 1, '29/1');
        CreateSeasons(BETFNSeason, '30/2', 'Autumn winter 2030/2031', 20301001D, 20310228D, 2, '29/2');

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Current Sales Season" := '24/1';
        BETFNFashionSetup."Current Season Of Evaluation" := '24/1';
        BETFNFashionSetup."Current Purchase Season" := '24/2';
        BETFNFashionSetup.Modify();
    end;
}