/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079245 "Zones Ext" extends Zones
{
    layout
    {
        addafter("Cross-Dock Bin Zone")
        {
            field("Fixed"; Fixed)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is fixed.';
            }
            field("Picking Zone"; "Picking Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is a picking zone.';
            }
            field("Reserve Zone"; "Reserve Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is a reserve zone.';
            }
            field("Short Name"; "Short Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Short Name.';
            }
            field(Replenish; Replenish)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone will be replenished.';
            }
            field("Replenish from Location"; "Replenish from Location")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the location code where the zone is replenished from.';
            }
            field("Replenish from Zone"; "Replenish from Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the zone code where the zone is replenished from.';
            }
            field("2 Step Multip. Taget Zone"; "2 Step Multip. Taget Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies "2 Step Multip. Taget Zone".';
            }
        }
    }
}
