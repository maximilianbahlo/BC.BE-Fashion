/// <summary>
/// [pullback]
/// </summary>
report 5594103 "BET FN Pull Back Get Locations"
{
    UsageCategory = None;
    Caption = 'Get Locations';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata Location = r;

    dataset
    {
        dataitem(Location; Location)
        {
            RequestFilterFields = "BET FN Shop", "Code", "BET FN Active";

            trigger OnAfterGetRecord()
            begin
                RunOk_G := true;
                CurrReport.Break();
            end;
        }
    }

    var
        RunOk_G: Boolean;

    procedure GetLocationFilter(var Location_PT: Record Location): Boolean
    begin
        Clear(Location_PT);
        Location_PT.CopyFilters(Location);
        exit(RunOk_G);
    end;

    procedure GetLocationGroupFilter(var LocationGroupFilter_P: Text): Boolean
    begin
        Clear(LocationGroupFilter_P);
        LocationGroupFilter_P := Location.GetFilter("BET FN Location Group Filter");
        exit(RunOk_G);
    end;
}

