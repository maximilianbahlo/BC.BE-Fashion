/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407695 "Countries/Regions Ext" extends "Countries/Regions"
{
    layout
    {
        addlast(Control1)
        {
            field("Reference Size"; "Reference Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Reference Size.';
            }
        }
    }

    procedure GetSelectionFilter_FN(): Text
    var
        CountryRegion_LT: Record "Country/Region";
        SelectionFilterManagement_LC: Codeunit "SelectionFilterManagement Fct.";
    begin
        CurrPage.SetSelectionFilter(CountryRegion_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCountryRegionCode_FN(CountryRegion_LT));
    end;
}
