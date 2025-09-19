namespace BeTerna.Fashion.Warehouse;

permissionset 5079464 "MDA-Whse - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Whse., Edit';
    IncludedPermissionSets = "MDA-Whse - View";
    Permissions =
        tabledata "BET FN Shipping Unit" = RIMD,
        tabledata "BET FN Shipping Cost" = RIMD,
        tabledata "BET FN Label Type" = RIMD,
        tabledata "BET FN Picking Carriage Header" = RIMD,
        tabledata "BET FN Picking Carriage Line" = RIMD,
        tabledata "BET FN Shipping Station" = RIMD,
        tabledata "BET FN Shpg Stations Rel Rpt" = RIMD,
        tabledata "BET FN Zone Group" = RIMD,
        tabledata "BET FN Zone Assigned" = RIMD,
        tabledata "BET FN Multipicking Colour" = RIMD;
}