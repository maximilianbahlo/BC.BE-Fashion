namespace BeTerna.Fashion.Warehouse;

permissionset 5079463 "MDA-Whse - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Whse., View', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN Label Type" = R,
        tabledata "BET FN Multipicking Colour" = R,
        tabledata "BET FN Picking Carriage Header" = R,
        tabledata "BET FN Picking Carriage Line" = R,
        tabledata "BET FN Ship. Cost" = R,
        tabledata "BET FN Shipping Station" = R,
        tabledata "BET FN Shipping Unit" = R,
        tabledata "BET FN Shpg Stations Rel Rpt" = R,
        tabledata "BET FN Zone Assigned" = R,
        tabledata "BET FN Zone Group" = R;
}