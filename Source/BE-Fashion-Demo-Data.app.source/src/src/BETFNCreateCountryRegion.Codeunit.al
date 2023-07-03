codeunit 50508 "BET FN Create Country/Region"
{
    trigger OnRun()
    begin
        CreateCountriesRegions();
    end;

    /// <summary>
    /// Creates Country/Region
    /// </summary>
    /// <param name="CountryRegion"></param>
    /// <param name="Code"></param>
    /// <param name="Name"></param>
    local procedure CreateCountryRegion(var CountryRegion: Record "Country/Region"; Code: Code[10]; Name: Text[50])
    begin
        CountryRegion.Init();
        CountryRegion.Code := Code;
        CountryRegion.Name := Name;
        CountryRegion.Validate("Address Format", CountryRegion."Address Format"::"City+Post Code");
        CountryRegion.Insert(true);
    end;

    /// <summary>
    /// Creates Countries/Regions that are not included in the extended rapid start configuration package
    /// </summary>
    local procedure CreateCountriesRegions()
    var
        CountryRegion: Record "Country/Region";
    begin
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'KR', 'Korea, Republik (Südkorea)');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'BD', 'Bangladesch');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'PK', 'Pakistan');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'GR', 'Griechenland');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'EG', 'Ägypten');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'AZ', 'Aserbaidschan');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'GQ', 'Äquatorialguinea');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'TM', 'Turkmenistan');
    end;
}