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
            }
        }
    }

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFNGetSelectionFilter(): Text
    var
        CountryRegion: Record "Country/Region";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(CountryRegion);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(CountryRegion, CountryRegion.FieldNo(Code)));
    end;
}
