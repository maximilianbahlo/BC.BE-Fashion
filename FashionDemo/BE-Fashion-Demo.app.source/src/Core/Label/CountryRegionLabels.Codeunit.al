namespace BeTerna.Fashion.Demo.Core;

codeunit 5241209 "Country/Region Labels"
{
    Access = Internal;

    var
        AustraliaTok: Label 'AU', Locked = true, MaxLength = 10;
        AustraliaLbl: Label 'Australia', MaxLength = 50;
        AustriaTok: Label 'AT', Locked = true, MaxLength = 10;
        AustriaLbl: Label 'Austria', MaxLength = 50;
        AzerbaijanTok: Label 'AZ', Locked = true, MaxLength = 10;
        AzerbaijanLbl: Label 'Azerbaijan', MaxLength = 50;
        BangladeshTok: Label 'BD', Locked = true, MaxLength = 10;
        BangladeshLbl: Label 'Bangladesh', MaxLength = 50;
        BelgiumTok: Label 'BE', Locked = true, MaxLength = 10;
        BelgiumLbl: Label 'Belgium', MaxLength = 50;
        CanadaTok: Label 'CA', Locked = true, MaxLength = 10;
        CanadaLbl: Label 'Canada', MaxLength = 50;
        ChinaTok: Label 'CN', Locked = true, MaxLength = 10;
        ChinaLbl: Label 'China', MaxLength = 50;
        CzechRepublicTok: Label 'CZ', Locked = true, MaxLength = 10;
        CzechRepublicLbl: Label 'Czech Republic', MaxLength = 50;
        DenmarkTok: Label 'DK', Locked = true, MaxLength = 10;
        DenmarkLbl: Label 'Denmark', MaxLength = 50;
        EgyptTok: Label 'EG', Locked = true, MaxLength = 10;
        EgyptLbl: Label 'Egypt', MaxLength = 50;
        EquatorialGuineaTok: Label 'GQ', Locked = true, MaxLength = 10;
        EquatorialGuineaLbl: Label 'Equatorial Guinea', MaxLength = 50;
        GermanyTok: Label 'DE', Locked = true, MaxLength = 10;
        GermanyLbl: Label 'Germany', MaxLength = 50;
        GreeceTok: Label 'GR', Locked = true, MaxLength = 10;
        GreeceLbl: Label 'Greece', MaxLength = 50;
        HungaryTok: Label 'HU', Locked = true, MaxLength = 10;
        HungaryLbl: Label 'Hungary', MaxLength = 50;
        IndiaTok: Label 'IN', Locked = true, MaxLength = 10;
        IndiaLbl: Label 'India', MaxLength = 50;
        ItalyTok: Label 'IT', Locked = true, MaxLength = 10;
        ItalyLbl: Label 'Italy', MaxLength = 50;
        KoreaTok: Label 'KR', Locked = true, MaxLength = 10;
        KoreaLbl: Label 'Korea, Republic of (South Korea)', MaxLength = 50;
        MaroccoTok: Label 'MA', Locked = true, MaxLength = 10;
        MaroccoLbl: Label 'Marocco', MaxLength = 50;
        NetherlandsTok: Label 'NL', Locked = true, MaxLength = 10;
        NetherlandsLbl: Label 'Netherlands', MaxLength = 50;
        NorwayTok: Label 'NO', Locked = true, MaxLength = 10;
        NorwayLbl: Label 'Norway', MaxLength = 50;
        PakistanTok: Label 'PK', Locked = true, MaxLength = 10;
        PakistanLbl: Label 'Pakistan', MaxLength = 50;
        SloveniaTok: Label 'SI', Locked = true, MaxLength = 10;
        SloveniaLbl: Label 'Slovenia', MaxLength = 50;
        SwitzerlandTok: Label 'CH', Locked = true, MaxLength = 10;
        SwitzerlandLbl: Label 'Switzerland', MaxLength = 50;
        TurkeyTok: Label 'TR', Locked = true, MaxLength = 10;
        TurkeyLbl: Label 'Turkey', MaxLength = 50;
        TurkmenistanTok: Label 'TM', Locked = true, MaxLength = 10;
        TurkmenistanLbl: Label 'Turkmenistan', MaxLength = 50;
        UnitedKingdomTok: Label 'GB', Locked = true, MaxLength = 10;
        UnitedKingdomLbl: Label 'United Kingdom', MaxLength = 50;
        USATok: Label 'US', Locked = true, MaxLength = 10;
        USALbl: Label 'United States', MaxLength = 50;
        FrTok: Label 'FR', Locked = true, MaxLength = 10;
        FranceLbl: Label 'France', MaxLength = 50;
        TnTok: Label 'TN', Locked = true, MaxLength = 10;
        TnLbl: Label 'Tunisia', MaxLength = 50;

    procedure GetAustraliaTok(): Code[10]
    begin
        exit(AustraliaTok);
    end;

    procedure GetAustraliaLbl(): Text[50]
    begin
        exit(AustraliaLbl);
    end;

    procedure GetAustriaTok(): Text[10]
    begin
        exit(AustriaTok);
    end;

    procedure GetAustriaLbl(): Text[50]
    begin
        exit(AustriaLbl);
    end;

    procedure GetAzerbaijanTok(): Code[10]
    begin
        exit(AzerbaijanTok);
    end;

    procedure GetAzerbaijanLbl(): Text[50]
    begin
        exit(AzerbaijanLbl);
    end;

    procedure GetBangladeshTok(): Code[10]
    begin
        exit(BangladeshTok);
    end;

    procedure GetBangladeshLbl(): Text[50]
    begin
        exit(BangladeshLbl);
    end;

    procedure GetBelgiumTok(): Code[10]
    begin
        exit(BelgiumTok);
    end;

    procedure GetBelgiumLbl(): Text[50]
    begin
        exit(BelgiumLbl);
    end;

    procedure GetCanadaTok(): Code[10]
    begin
        exit(CanadaTok);
    end;

    procedure GetCanadaLbl(): Text[50]
    begin
        exit(CanadaLbl);
    end;

    procedure GetChinaTok(): Code[10]
    begin
        exit(ChinaTok);
    end;

    procedure GetChinaLbl(): Text[50]
    begin
        exit(ChinaLbl);
    end;

    procedure GetCzechRepublicTok(): Code[10]
    begin
        exit(CzechRepublicTok);
    end;

    procedure GetCzechRepublicLbl(): Text[50]
    begin
        exit(CzechRepublicLbl);
    end;

    procedure GetDenmarkTok(): Code[10]
    begin
        exit(DenmarkTok);
    end;

    procedure GetDenmarkLbl(): Text[50]
    begin
        exit(DenmarkLbl);
    end;

    procedure GetEgyptTok(): Code[10]
    begin
        exit(EgyptTok);
    end;

    procedure GetEgyptLbl(): Text[50]
    begin
        exit(EgyptLbl);
    end;

    procedure GetEquatorialGuineaTok(): Code[10]
    begin
        exit(EquatorialGuineaTok);
    end;

    procedure GetEquatorialGuineaLbl(): Text[50]
    begin
        exit(EquatorialGuineaLbl);
    end;

    procedure GetGermanyTok(): Text[10]
    begin
        exit(GermanyTok);
    end;

    procedure GetGermanyLbl(): Text[50]
    begin
        exit(GermanyLbl);
    end;

    procedure GetGreeceTok(): Code[10]
    begin
        exit(GreeceTok);
    end;

    procedure GetGreeceLbl(): Text[50]
    begin
        exit(GreeceLbl);
    end;

    procedure GetHungaryTok(): Code[10]
    begin
        exit(HungaryTok);
    end;

    procedure GetHungaryLbl(): Text[50]
    begin
        exit(HungaryLbl);
    end;

    procedure GetIndiaTok(): Code[10]
    begin
        exit(IndiaTok);
    end;

    procedure GetIndiaLbl(): Text[50]
    begin
        exit(IndiaLbl);
    end;

    procedure GetItalyTok(): Code[10]
    begin
        exit(ItalyTok);
    end;

    procedure GetItalyLbl(): Text[50]
    begin
        exit(ItalyLbl);
    end;

    procedure GetKoreaTok(): Code[10]
    begin
        exit(KoreaTok);
    end;

    procedure GetKoreaLbl(): Text[50]
    begin
        exit(KoreaLbl);
    end;

    procedure GetMaroccoTok(): Code[10]
    begin
        exit(MaroccoTok);
    end;

    procedure GetMaroccoLbl(): Text[50]
    begin
        exit(MaroccoLbl);
    end;

    procedure GetNetherlandsTok(): Code[10]
    begin
        exit(NetherlandsTok);
    end;

    procedure GetNetherlandsLbl(): Text[50]
    begin
        exit(NetherlandsLbl);
    end;

    procedure GetNorwayTok(): Code[10]
    begin
        exit(NorwayTok);
    end;

    procedure GetNorwayLbl(): Text[50]
    begin
        exit(NorwayLbl);
    end;

    procedure GetPakistanTok(): Code[10]
    begin
        exit(PakistanTok);
    end;

    procedure GetPakistanLbl(): Text[50]
    begin
        exit(PakistanLbl);
    end;

    procedure GetSloveniaTok(): Code[10]
    begin
        exit(SloveniaTok);
    end;

    procedure GetSloveniaLbl(): Text[50]
    begin
        exit(SloveniaLbl);
    end;

    procedure GetSwitzerlandTok(): Code[10]
    begin
        exit(SwitzerlandTok);
    end;

    procedure GetSwitzerlandLbl(): Text[50]
    begin
        exit(SwitzerlandLbl);
    end;

    procedure GetTurkeyTok(): Code[10]
    begin
        exit(TurkeyTok);
    end;

    procedure GetTurkeyLbl(): Text[50]
    begin
        exit(TurkeyLbl);
    end;

    procedure GetTurkmenistanTok(): Code[10]
    begin
        exit(TurkmenistanTok);
    end;

    procedure GetTurkmenistanLbl(): Text[50]
    begin
        exit(TurkmenistanLbl);
    end;

    procedure GetUnitedKingdomTok(): Code[10]
    begin
        exit(UnitedKingdomTok);
    end;

    procedure GetUnitedKingdomLbl(): Text[50]
    begin
        exit(UnitedKingdomLbl);
    end;

    procedure GetUSATok(): Code[10]
    begin
        exit(USATok);
    end;

    procedure GetUSALbl(): Text[50]
    begin
        exit(USALbl);
    end;

    procedure GetFranceTok(): Code[10]
    begin
        exit(FrTok);
    end;

    procedure GetFranceLbl(): Text[50]
    begin
        exit(FranceLbl);
    end;

    procedure GetTunisiaTok(): Code[10]
    begin
        exit(TnTok);
    end;

    procedure GetTunisiaLbl(): Text[50]
    begin
        exit(TnLbl);
    end;
}