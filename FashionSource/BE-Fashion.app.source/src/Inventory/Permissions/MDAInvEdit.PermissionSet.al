namespace BeTerna.Fashion.Inventory;

permissionset 5079362 "MDA-Inv - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Inventory, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Inv - View";
    Permissions =
        tabledata "BET FN Location Attr Category" = RIMD,
        tabledata "BET FN Location Attribute" = RIMD,
        tabledata "BET FN Loc Attr Value" = RIMD,
        tabledata "BET FN Loc Attr Translation" = RIMD,
        tabledata "BET FN Loc Attr Val Trans" = RIMD,
        tabledata "BET FN Loc Attr Value Mapping" = RIMD,
        tabledata "BET FN Location Group" = RIMD,
        tabledata "BET FN Location Assigned" = RIMD,
        tabledata "BET FN Opening Times" = RIMD,
        tabledata "BET FN Sales Zone" = RIMD,
        tabledata "BET FN Sales Area" = RIMD;
}