#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594446 "BET FD Create Country/Region"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
        if not CountryRegion.Get(Code) then begin
            CountryRegion.Init();
            CountryRegion.Code := Code;
            CountryRegion.Name := Name;
            CountryRegion.Validate("Address Format", CountryRegion."Address Format"::"City+Post Code");
            CountryRegion.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates Countries/Regions that are not included in the extended rapid start configuration package
    /// </summary>
    local procedure CreateCountriesRegions()
    var
        CountryRegion: Record "Country/Region";
    begin
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'KR', 'Korea, Republic of (South Korea)');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'BD', 'Bangladesh');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'PK', 'Pakistan');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'GR', 'Greece');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'EG', 'Egypt');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'AZ', 'Azerbaijan');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'GQ', 'Equatorial Guinea');
        Clear(CountryRegion);
        CreateCountryRegion(CountryRegion, 'TM', 'Turkmenistan');
    end;
}