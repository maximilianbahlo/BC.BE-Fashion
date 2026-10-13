namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5241225 "Create Season"
{
    Access = Internal;
    Permissions = tabledata "BET FN Season" = ri;

    var
        BETFNSeasonGlobal: Record "BET FN Season";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        UnsupportedSeasonTypeErr: Label 'Unsupported season type %1.', Comment = '%1 is the season type number that is not supported.';

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateSeasonSpringSummerInYear2010();
        CreateSeasonAutumnWinterInYear2010();
        CreateSeasonAutumnWinterInYear2016();
        CreateSeasonFullYear2019(); // --> einen Season 1900 löschen
        CreateSeasonSpringSummerInYear2019();
        CreateSeasonAutumnWinterInYear2019();
        CreateSeasonFullYearInYear2020();
        CreateSeasonSpringSummerInYear2020();
        CreateSeasonAutumnWinterInYear2020();
        CreateSeasonFullYearInYear2021();
        CreateSeasonSpringSummerInYear2021();
        CreateSeasonAutumnWinterInYear2021();
        CreateSeasonFullYearInYear2022();
        CreateSeasonSpringSummerInYear2022();
        CreateSeasonAutumnWinterInYear2022();
        CreateSeasonFullYearInYear2023();
        CreateSeasonSpringSummerInYear2023();
        CreateSeasonAutumnWinterInYear2023();
        CreateSeasonFullYearInYear2024();
        CreateSeasonSpringSummerInYear2024();
        CreateSeasonAutumnWinterInYear2024();
        CreateSeasonFullYearInYear2025();
        CreateSeasonSpringSummerInYear2025();
        CreateSeasonAutumnWinterInYear2025();
        CreateSeasonFullYearInYear2026();
        CreateSeasonSpringSummerInYear2026();
        CreateSeasonAutumnWinterInYear2026();
        CreateSeasonFullYearInYear2027();
        CreateSeasonSpringSummerInYear2027();
        CreateSeasonAutumnWinterInYear2027();
        CreateSeasonFullYearInYear2028();
        CreateSeasonSpringSummerInYear2028();
        CreateSeasonAutumnWinterInYear2028();
        CreateSeasonFullYearInYear2029();
        CreateSeasonSpringSummerInYear2029();
        CreateSeasonAutumnWinterInYear2029();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateSeasonFullYearInYear2030();
        CreateSeasonSpringSummerInYear2030();
        CreateSeasonAutumnWinterInYear2030();
    end;

    procedure CreateSeasonSpringSummerInYear2010(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1011Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2010Tok()), 20100301D, 20100930D, 1, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2010(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1022Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2010Tok()), 20101001D, 20110228D, 2, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2016(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1602Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2016Tok()), 20161001D, 20170228D, 2, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYear2019(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1901Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2019Tok()), 20190101D, 20191231D, 0, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2019(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1911Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2019Tok()), 20190301D, 20190930D, 1, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2019(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason1922Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2019Tok(), LabelMgmt.GetYear2020Tok()), 20191001D, 20200229D, 2, '');
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2020(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2000Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2020Tok()), 20200101D, 20201231D, 0, CreateSeasonFullYear2019());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2020(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2011Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2020Tok()), 20200301D, 20200930D, 1, CreateSeasonSpringSummerInYear2019());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2020(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2022Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2020Tok(), LabelMgmt.GetYear2021Tok()), 20201001D, 20210228D, 2, CreateSeasonAutumnWinterInYear2019());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2021(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2100Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2021Tok()), 20210101D, 20211231D, 0, CreateSeasonFullYearInYear2020());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2021(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2111Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2021Tok()), 20210301D, 20210930D, 1, CreateSeasonSpringSummerInYear2020());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2021(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2122Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2021Tok(), LabelMgmt.GetYear2022Tok()), 20211001D, 20220228D, 2, CreateSeasonAutumnWinterInYear2020());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2022(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2200Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2022Tok()), 20220101D, 20221231D, 0, CreateSeasonFullYearInYear2021());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2022(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2211Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2022Tok()), 20220301D, 20220930D, 1, CreateSeasonSpringSummerInYear2021());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2022(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2222Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2022Tok(), LabelMgmt.GetYear2023Tok()), 20221001D, 20230228D, 2, CreateSeasonAutumnWinterInYear2021());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2023(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2300Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2023Tok()), 20230101D, 20231231D, 0, CreateSeasonFullYearInYear2022());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2023(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2311Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2023Tok()), 20230301D, 20230930D, 1, CreateSeasonSpringSummerInYear2022());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2023(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2322Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2023Tok(), LabelMgmt.GetYear2024Tok()), 20231001D, 20240229D, 2, CreateSeasonAutumnWinterInYear2022());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2024(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2400Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2024Tok()), 20240101D, 20241231D, 0, CreateSeasonFullYearInYear2023());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2024(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2411Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2024Tok()), 20240301D, 20240930D, 1, CreateSeasonSpringSummerInYear2023());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2024(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2422Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2024Tok(), LabelMgmt.GetYear2025Tok()), 20241001D, 20250228D, 2, CreateSeasonAutumnWinterInYear2023());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2025(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2500Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2025Tok()), 20250101D, 20251231D, 0, CreateSeasonFullYearInYear2024());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2025(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2511Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2025Tok()), 20250301D, 20250930D, 1, CreateSeasonSpringSummerInYear2024());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2025(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2522Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2025Tok(), LabelMgmt.GetYear2026Tok()), 20251001D, 20260228D, 2, CreateSeasonAutumnWinterInYear2024());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2026(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2600Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2026Tok()), 20260101D, 20261231D, 0, CreateSeasonFullYearInYear2025());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2026(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2611Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2026Tok()), 20260301D, 20260930D, 1, CreateSeasonSpringSummerInYear2025());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2026(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2622Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2026Tok(), LabelMgmt.GetYear2027Tok()), 20261001D, 20270228D, 2, CreateSeasonAutumnWinterInYear2025());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2027(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2700Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2027Tok()), 20270101D, 20271231D, 0, CreateSeasonFullYearInYear2026());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2027(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2711Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2027Tok()), 20270301D, 20270930D, 1, CreateSeasonSpringSummerInYear2026());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2027(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2722Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2027Tok(), LabelMgmt.GetYear2028Tok()), 20271001D, 20280229D, 2, CreateSeasonAutumnWinterInYear2026());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2028(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2800Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2028Tok()), 20280101D, 20281231D, 0, CreateSeasonFullYearInYear2027());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2028(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2811Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2028Tok()), 20280301D, 20280930D, 1, CreateSeasonSpringSummerInYear2027());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2028(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2822Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2028Tok(), LabelMgmt.GetYear2029Tok()), 20281001D, 20290228D, 2, CreateSeasonAutumnWinterInYear2027());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2029(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2900Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2029Tok()), 20290101D, 20291231D, 0, CreateSeasonFullYearInYear2028());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2029(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2911Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2029Tok()), 20290301D, 20290930D, 1, CreateSeasonSpringSummerInYear2028());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2029(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason2922Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2029Tok(), LabelMgmt.GetYear2030Tok()), 20291001D, 20300228D, 2, CreateSeasonAutumnWinterInYear2028());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonFullYearInYear2030(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason3000Tok(), StrSubstNo(LabelMgmt.GetFullYearLbl(), LabelMgmt.GetYear2030Tok()), 20300101D, 20301231D, 0, CreateSeasonFullYearInYear2029());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonSpringSummerInYear2030(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason3011Tok(), StrSubstNo(LabelMgmt.GetSpringSummerLbl(), LabelMgmt.GetYear2030Tok()), 20300301D, 20300930D, 1, CreateSeasonSpringSummerInYear2029());
        exit(BETFNSeasonGlobal.Code);
    end;

    procedure CreateSeasonAutumnWinterInYear2030(): Code[10]
    begin
        Clear(BETFNSeasonGlobal);
        CreateSeasons(BETFNSeasonGlobal, LabelMgmt.GetSeason3022Tok(), StrSubstNo(LabelMgmt.GetAutumnWinterLbl(), LabelMgmt.GetYear2030Tok(), LabelMgmt.GetYear2031Tok()), 20301001D, 20310228D, 2, CreateSeasonAutumnWinterInYear2029());
        exit(BETFNSeasonGlobal.Code);
    end;

    local procedure CreateSeasons(var BETFNSeason: Record "BET FN Season"; SeasonCode: Code[10]; SeasonDescription: Text[30]; StartDate: Date; EndDate: Date; SeasonType: Integer; SeasonToCompare: Code[10])
    var
        ErrorInfo: ErrorInfo;
        MappedSeasonType: Enum "BET FN Season Type";
    begin
        if not BETFNSeason.Get(SeasonCode) then begin
            BETFNSeason.Init();
            BETFNSeason.Validate(Code, SeasonCode);
            BETFNSeason.Validate(Description, SeasonDescription);
            BETFNSeason.Validate("Starting Date", StartDate);
            BETFNSeason.Validate("End Date", EndDate);
            case SeasonType of
                0:
                    MappedSeasonType := Enum::"BET FN Season Type"::"All Year";
                1:
                    MappedSeasonType := Enum::"BET FN Season Type"::Summer;
                2:
                    MappedSeasonType := Enum::"BET FN Season Type"::Winter;
                else begin
                    ErrorInfo.Message := StrSubstNo(UnsupportedSeasonTypeErr, SeasonType);
                    ErrorInfo.ErrorType := ErrorType::Internal;
                    Error(ErrorInfo);
                end;
            end;
            BETFNSeason.Validate("SeasonType", MappedSeasonType);
            BETFNSeason.Validate("Season To Compare", SeasonToCompare);
            BETFNSeason.Insert(true);
        end;
    end;
}