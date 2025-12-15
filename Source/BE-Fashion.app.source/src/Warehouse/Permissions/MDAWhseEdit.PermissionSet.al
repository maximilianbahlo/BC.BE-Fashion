namespace BeTerna.Fashion.Warehouse;

permissionset 5079464 "MDA-Whse - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Whse., Edit';
    IncludedPermissionSets = "MDA-Whse - View";
    Permissions =
        tabledata "BET FN Shipping Unit" = Rimd,
        tabledata "BET FN Shipping Cost" = Rimd,
        tabledata "BET FN Label Type" = Rimd,
        tabledata "BET FN Picking Carriage Header" = Rimd,
        tabledata "BET FN Picking Carriage Line" = Rimd,
        tabledata "BET FN Shipping Station" = Rimd,
        tabledata "BET FN Shpg Stations Rel Rpt" = Rimd,
        tabledata "BET FN Zone Group" = Rimd,
        tabledata "BET FN Zone Assigned" = Rimd,
        tabledata "BET FN Multipicking Colour" = Rimd;
}