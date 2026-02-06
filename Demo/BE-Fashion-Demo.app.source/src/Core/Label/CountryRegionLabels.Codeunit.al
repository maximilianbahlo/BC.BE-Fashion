namespace BeTerna.Fashion.Demo.Core;

codeunit 5240909 "Country/Region Labels"
{
    Access = Internal;

    var
        AustraliaTok: Label 'AU', Locked = true;
        AustraliaLbl: Label 'Australia';
        AustriaTok: Label 'AT', Locked = true;
        AustriaLbl: Label 'Austria';
        AzerbaijanTok: Label 'AZ', Locked = true;
        AzerbaijanLbl: Label 'Azerbaijan';
        BangladeshTok: Label 'BD', Locked = true;
        BangladeshLbl: Label 'Bangladesh';
        BelgiumTok: Label 'BE', Locked = true;
        BelgiumLbl: Label 'Belgium';
        CanadaTok: Label 'CA', Locked = true;
        CanadaLbl: Label 'Canada';
        ChinaTok: Label 'CN', Locked = true;
        ChinaLbl: Label 'China';
        CzechRepublicTok: Label 'CZ', Locked = true;
        CzechRepublicLbl: Label 'Czech Republic';
        DenmarkTok: Label 'DK', Locked = true;
        DenmarkLbl: Label 'Denmark';
        EgyptTok: Label 'EG', Locked = true;
        EgyptLbl: Label 'Egypt';
        EquatorialGuineaTok: Label 'GQ', Locked = true;
        EquatorialGuineaLbl: Label 'Equatorial Guinea';
        GermanyTok: Label 'DE', Locked = true;
        GermanyLbl: Label 'Germany';
        GreeceTok: Label 'GR', Locked = true;
        GreeceLbl: Label 'Greece';
        HungaryTok: Label 'HU', Locked = true;
        HungaryLbl: Label 'Hungary';
        IndiaTok: Label 'IN', Locked = true;
        IndiaLbl: Label 'India';
        ItalyTok: Label 'IT', Locked = true;
        ItalyLbl: Label 'Italy';
        KoreaTok: Label 'KR', Locked = true;
        KoreaLbl: Label 'Korea, Republic of (South Korea)';
        MaroccoTok: Label 'MA', Locked = true;
        MaroccoLbl: Label 'Marocco';
        NetherlandsTok: Label 'NL', Locked = true;
        NetherlandsLbl: Label 'Netherlands';
        NorwayTok: Label 'NO', Locked = true;
        NorwayLbl: Label 'Norway';
        PakistanTok: Label 'PK', Locked = true;
        PakistanLbl: Label 'Pakistan';
        SloveniaTok: Label 'SI', Locked = true;
        SloveniaLbl: Label 'Slovenia';
        SwitzerlandTok: Label 'CH', Locked = true;
        SwitzerlandLbl: Label 'Switzerland';
        TurkeyTok: Label 'TR', Locked = true;
        TurkeyLbl: Label 'Turkey';
        TurkmenistanTok: Label 'TM', Locked = true;
        TurkmenistanLbl: Label 'Turkmenistan';
        UnitedKingdomTok: Label 'GB', Locked = true;
        UnitedKingdomLbl: Label 'United Kingdom';
        USATok: Label 'US', Locked = true;
        USALbl: Label 'United States';
        FrTok: Label 'FR', Locked = true;
        FranceLbl: Label 'France';
        TnTok: Label 'TN', Locked = true;
        TnLbl: Label 'Tunisia';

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