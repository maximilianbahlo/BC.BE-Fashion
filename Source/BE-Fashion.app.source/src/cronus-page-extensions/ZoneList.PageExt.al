pageextension 5079244 "Zone List Ext" extends "Zone List"
{
    layout
    {
        addafter("Special Equipment Code")
        {
            field("Fixed"; Fixed)
            {
            }
            field("Picking Zone"; "Picking Zone")
            {
            }
            field("Reserve Zone"; "Reserve Zone")
            {
            }
            field("Short Name"; "Short Name")
            {
            }
        }

        addafter("Zone Ranking")
        {
            field(Replenish; Replenish)
            {
            }
            field("Replenish from Location"; "Replenish from Location")
            {
            }
            field("Replenish from Zone"; "Replenish from Zone")
            {
            }
            field("2 Step Multip. Taget Zone"; "2 Step Multip. Taget Zone")
            {
            }
        }
    }
}
