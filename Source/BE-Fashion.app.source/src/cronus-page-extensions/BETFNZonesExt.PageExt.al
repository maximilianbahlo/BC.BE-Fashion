/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079245 "BET FN Zones Ext" extends Zones
{
    layout
    {
        addafter("Cross-Dock Bin Zone")
        {
            field("Fixed"; "BET FN Fixed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is fixed.';
            }
            field("Picking Zone"; "BET FN Picking Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is a picking zone.';
            }
            field("Reserve Zone"; "BET FN Reserve Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone is a reserve zone.';
            }
            field("Short Name"; "BET FN Short Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Short Name.';
            }
            field(Replenish; "BET FN Replenish")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the zone will be replenished.';
            }
            field("Replenish from Location"; "BET FN Replenish From Location")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the location code where the zone is replenished from.';
            }
            field("Replenish from Zone"; "BET FN Replenish From Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the zone code where the zone is replenished from.';
            }
            field("2 Step Multip. Taget Zone"; "BET FN 2MP Target Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies "2 Step Multip. Taget Zone".';
            }
        }
    }
}
