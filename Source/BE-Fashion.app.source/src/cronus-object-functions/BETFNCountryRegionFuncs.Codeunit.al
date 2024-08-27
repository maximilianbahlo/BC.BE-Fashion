/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232545 "BET FN Country Region Funcs"
{


    /// <summary>
    /// ValidateISOCode_FN.
    /// </summary>
    /// <param name="CountryRegion_PT">VAR Record "Country/Region".</param>
    procedure ValidateISOCode_FN(var CountryRegion_PT: Record "Country/Region")
    var
        CountryRegion_LT: Record "Country/Region";
        AlreadyInUseForErr: Label '%1 %2 is already in use for %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB9 ISO Code - OnValidate().
        if CountryRegion_PT."ISO Code" <> '' then begin
            CountryRegion_LT.Reset();
            CountryRegion_LT.SetFilter(Code, '<>%1', CountryRegion_PT.Code);
            CountryRegion_LT.SetRange("ISO Code", CountryRegion_PT."ISO Code");
            if CountryRegion_LT.FindFirst() then
                Error(AlreadyInUseForErr, CountryRegion_PT.FieldCaption(CountryRegion_PT."ISO Code"), CountryRegion_PT."ISO Code", CountryRegion_PT.TableCaption(), CountryRegion_LT.Code);
        end;
    end;

    /// <summary>
    /// ValidateReferenceSize_FN.
    /// </summary>
    /// <param name="CountryRegion_PT">VAR Record "Country/Region".</param>
    procedure ValidateReferenceSize_FN(var CountryRegion_PT: Record "Country/Region")
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB9 Reference Size - OnValidate().
        //FN ROP 27.06.18
        MatrixMgt_LC.CheckCountryForSizeTranslation(CountryRegion_PT, true);
    end;
}

