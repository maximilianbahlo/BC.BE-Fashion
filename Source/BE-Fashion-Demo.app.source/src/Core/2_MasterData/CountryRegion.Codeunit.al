namespace BeTerna.Fashion.Demo.Core; using Microsoft.Foundation.Address;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240900 "Country/Region"
{
    Access = Internal;
    Permissions = tabledata "Country/Region" = dir;

    var
        CountryRegionGlobal: Record "Country/Region";
        CountryRegionLabels: Codeunit "Country/Region Labels";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateKorea();
        CreateBangladesh();
        CreatePakistan();
        CreateGreece();
        CreateEgypt();
        CreateAzerbaijan();
        CreateEquatorialGuinea();
        CreateTurkmenistan();
        CreateGermany();
        CreateAustria();
        CreateChina();
        CreateIndia();
        CreateMarocco();
        CreateNetherlands();
        CreateItaly();
        CreateBelgium();
        CreateSlovenia();
        CreateSwitzerland();
        CreateTurkey();
        CreateUnitedKingdom();
        CreateDenmark();
        CreateHungary();
        CreateCzechRepublic();
        CreateNorway();
        CreateFrance();
        CreateTunisia();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateUSA();
        CreateCanada();
        CreateAustralia();
    end;

    procedure CreateKorea(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetKoreaTok(), CountryRegionLabels.GetKoreaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateBangladesh(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetBangladeshTok(), CountryRegionLabels.GetBangladeshLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreatePakistan(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetPakistanTok(), CountryRegionLabels.GetPakistanLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateGreece(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetGreeceTok(), CountryRegionLabels.GetGreeceLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateEgypt(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetEgyptTok(), CountryRegionLabels.GetEgyptLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateAzerbaijan(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetAzerbaijanTok(), CountryRegionLabels.GetAzerbaijanLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateEquatorialGuinea(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetEquatorialGuineaTok(), CountryRegionLabels.GetEquatorialGuineaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateTurkmenistan(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetTurkmenistanTok(), CountryRegionLabels.GetTurkmenistanLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateGermany(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetGermanyTok(), CountryRegionLabels.GetGermanyLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateAustria(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetAustriaTok(), CountryRegionLabels.GetAustriaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateChina(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetChinaTok(), CountryRegionLabels.GetChinaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateIndia(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetIndiaTok(), CountryRegionLabels.GetIndiaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateMarocco(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetMaroccoTok(), CountryRegionLabels.GetMaroccoLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateNetherlands(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetNetherlandsTok(), CountryRegionLabels.GetNetherlandsLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateItaly(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetItalyTok(), CountryRegionLabels.GetItalyLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateUSA(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetUSATok(), CountryRegionLabels.GetUSALbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateBelgium(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetBelgiumTok(), CountryRegionLabels.GetBelgiumLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateSlovenia(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetSloveniaTok(), CountryRegionLabels.GetSloveniaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateSwitzerland(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetSwitzerlandTok(), CountryRegionLabels.GetSwitzerlandLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateTurkey(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetTurkeyTok(), CountryRegionLabels.GetTurkeyLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateUnitedKingdom(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetUnitedKingdomTok(), CountryRegionLabels.GetUnitedKingdomLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateCanada(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetCanadaTok(), CountryRegionLabels.GetCanadaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateDenmark(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetDenmarkTok(), CountryRegionLabels.GetDenmarkLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateAustralia(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetAustraliaTok(), CountryRegionLabels.GetAustraliaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateHungary(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetHungaryTok(), CountryRegionLabels.GetHungaryLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateCzechRepublic(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetCzechRepublicTok(), CountryRegionLabels.GetCzechRepublicLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateNorway(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetNorwayTok(), CountryRegionLabels.GetNorwayLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateFrance(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetFranceTok(), CountryRegionLabels.GetFranceLbl());
        exit(CountryRegionGlobal.Code);
    end;

    procedure CreateTunisia(): Code[10]
    begin
        Clear(CountryRegionGlobal);
        CreateCountryRegion(CountryRegionGlobal, CountryRegionLabels.GetTunisiaTok(), CountryRegionLabels.GetTunisiaLbl());
        exit(CountryRegionGlobal.Code);
    end;

    local procedure CreateCountryRegion(var CountryRegion: Record "Country/Region"; Code: Code[10]; Name: Text[50])
    begin
        if not CountryRegion.Get(Code) then begin
            CountryRegion.Init();
            CountryRegion.Validate(Code, Code);
            CountryRegion.Validate(Name, Name);
            CountryRegion.Validate("Address Format", CountryRegion."Address Format"::"City+Post Code");
            CountryRegion.Insert(true);
        end;
    end;
}