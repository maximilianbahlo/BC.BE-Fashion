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
            field("BET FN Fixed"; Rec."BET FN Fixed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the zone is fixed.';
            }
            field("BET FN Picking Zone"; Rec."BET FN Picking Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the zone is a picking zone.';
            }
            field("BET FN Reserve Zone"; Rec."BET FN Reserve Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the zone is a reserve zone.';
            }
            field("BET FN Short Name"; Rec."BET FN Short Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Short Name.';
            }
            field("BET FN Replenish"; Rec."BET FN Replenish")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the zone will be replenished.';
            }
            field("BET FN Replenish From Location"; Rec."BET FN Replenish From Location")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the location code where the zone is replenished from.';
            }
            field("BET FN Replenish From Zone"; Rec."BET FN Replenish From Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the zone code where the zone is replenished from.';
            }
            field("BET FN 2MP Target Zone"; Rec."BET FN 2MP Target Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies "2 Step Multip. Taget Zone".';
            }
        }
    }
}
