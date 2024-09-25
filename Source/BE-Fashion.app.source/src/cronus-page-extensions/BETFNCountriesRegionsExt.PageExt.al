/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407695 "BET FN Countries Regions Ext" extends "Countries/Regions"
{
    layout
    {
        addlast(Control1)
        {
            field("BET FN Reference Size"; Rec."BET FN Reference Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Reference Size.';
            }
        }
    }

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFNGetSelectionFilter(): Text
    var
        CountryRegion_LT: Record "Country/Region";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(CountryRegion_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCountryRegionCode_FN(CountryRegion_LT));
    end;
}
